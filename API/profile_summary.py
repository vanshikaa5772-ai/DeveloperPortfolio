"""Read the saved public API responses using Python's standard library."""
import json
from pathlib import Path

folder = Path(__file__).resolve().parent
profile = json.loads((folder / 'github_profile.json').read_text(encoding='utf-8'))
posts = json.loads((folder / 'sample_posts.json').read_text(encoding='utf-8'))
for field in ('name', 'public_repos', 'followers', 'created_at'):
    print(f'{field}: {profile[field]}')
print(f'Posts: {len(posts)}')
