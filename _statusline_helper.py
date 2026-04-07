import json, sys, os

p = sys.argv[1]
if os.path.exists(p) and os.path.getsize(p) > 0:
    with open(p, 'r') as f:
        data = json.load(f)
else:
    data = {}

data['statusLine'] = {
    'type': 'command',
    'command': 'cat > /dev/null; echo "$(pwd) | $(git rev-parse --abbrev-ref HEAD 2>/dev/null)"'
}

with open(p, 'w') as f:
    json.dump(data, f, indent=2)
    f.write('\n')

print('Updated ' + p)
