import hashlib, pathlib, sys
p = pathlib.Path(sys.argv[1] if len(sys.argv) > 1 else 'model.safetensors')
h = hashlib.sha256(p.read_bytes()).hexdigest()
expected='11297bcb6bd88f3f1436be063efd30711b01258c849e6b1f40cdcb4f71795305'
print('sha256:', h)
print('OK' if h == expected else 'MISMATCH')
