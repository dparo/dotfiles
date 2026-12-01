function csv2json
    python3 -c '
import argparse
import csv
import io
import json
import sys

parser = argparse.ArgumentParser(prog="csv2json")
parser.add_argument("delimiter", nargs="?", help="single-character field delimiter")
args = parser.parse_args(sys.argv[1:])

delimiter = args.delimiter
if delimiter is not None and len(delimiter) != 1:
    parser.error("delimiter must be a single character")

sys.stdin.reconfigure(newline="")
data = sys.stdin.read()

if delimiter is None:
    if data:
        try:
            delimiter = csv.Sniffer().sniff(data[:8192], delimiters=",\t;|").delimiter
        except csv.Error:
            parser.error("could not detect the delimiter. Pass it explicitly.")
    else:
        delimiter = ","

rows = csv.DictReader(io.StringIO(data, newline=""), delimiter=delimiter)
json.dump(list(rows), sys.stdout, ensure_ascii=False)
sys.stdout.write("\n")
' $argv
end
