# s-expression reader for chirality sources: comment stripping, positions.
import re, os

def strip_and_parse(text):
    """Return list of top-level forms. Each node: ('list', [children], line, endline) or ('atom', s, line) or ('str', s, line)."""
    i, n, line = 0, len(text), 1
    stack = [[]]
    starts = []
    while i < n:
        c = text[i]
        if c == '\n':
            line += 1; i += 1; continue
        if c in ' \t\r':
            i += 1; continue
        if c == ';':
            while i < n and text[i] != '\n': i += 1
            continue
        if c == '"':
            j = i + 1; buf = []; l0 = line
            while j < n and text[j] != '"':
                if text[j] == '\\' and j + 1 < n:
                    buf.append(text[j:j+2]); j += 2; continue
                if text[j] == '\n': line += 1
                buf.append(text[j]); j += 1
            stack[-1].append(('str', ''.join(buf), l0))
            i = j + 1; continue
        if c == '(' or c == '[':
            stack.append([]); starts.append(line); i += 1; continue
        if c == ')' or c == ']':
            kids = stack.pop(); l0 = starts.pop()
            stack[-1].append(('list', kids, l0, line))
            i += 1; continue
        j = i
        while j < n and text[j] not in ' \t\r\n()[];"':
            j += 1
        stack[-1].append(('atom', text[i:j], line))
        i = j
    return stack[0]

def show(node, maxlen=10**9):
    if node[0] == 'atom': s = node[1]
    elif node[0] == 'str': s = '"' + node[1] + '"'
    else: s = '(' + ' '.join(show(k) for k in node[1]) + ')'
    return s if len(s) <= maxlen else s[:maxlen] + '...'

def head(node):
    if node[0] == 'list' and node[1] and node[1][0][0] == 'atom':
        return node[1][0][1]
    return None
