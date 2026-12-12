#!/usr/bin/env python3
"""Show the previous month, current month, and next four months in Yad."""

import calendar
import datetime
import html
import itertools
import re
import subprocess


today = datetime.date.today()
formatter = calendar.TextCalendar(firstweekday=calendar.MONDAY)
months = []
for offset in range(-1, 5):
    year, month = divmod(today.year * 12 + today.month - 1 + offset, 12)
    months.append(formatter.formatmonth(year, month + 1).splitlines())

rows = []
for start in range(0, len(months), 3):
    group = months[start : start + 3]
    for row_index, lines in enumerate(itertools.zip_longest(*group, fillvalue="")):
        cells = [html.escape(line.ljust(20)) for line in lines]
        if start == 0 and row_index >= 2:
            cells[1] = re.sub(
                rf"(?<!\d){today.day}(?!\d)",
                r'<span foreground="#f0f0f0" background="#52636c" weight="bold">\g<0></span>',
                cells[1],
                count=1,
            )
        rows.append("    ".join(cells).rstrip())
    rows.append("")

markup = "\n".join(
    f'<span font_desc="Monospace 12">{row}</span>' for row in rows
)
subprocess.run(
    [
        "yad",
        "--text-info",
        "--formatted",
        "--title=Waybar Calendar",
        "--width=760",
        "--height=420",
        "--margins=20",
        "--button=Close:0",
    ],
    input=markup,
    text=True,
    check=False,
)
