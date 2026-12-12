#!/usr/bin/env python3
"""Show the current month and the next four months in a Yad window."""

import calendar
import datetime
import html
import itertools
import subprocess


today = datetime.date.today()
formatter = calendar.TextCalendar(firstweekday=calendar.MONDAY)
months = []
for offset in range(5):
    year, month = divmod(today.year * 12 + today.month - 1 + offset, 12)
    months.append(formatter.formatmonth(year, month + 1).splitlines())

rows = []
for start in range(0, len(months), 3):
    group = months[start : start + 3]
    for lines in itertools.zip_longest(*group, fillvalue=""):
        rows.append("    ".join(line.ljust(20) for line in lines).rstrip())
    rows.append("")

markup = "\n".join(
    f'<span font_desc="Monospace 12">{html.escape(row)}</span>' for row in rows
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
