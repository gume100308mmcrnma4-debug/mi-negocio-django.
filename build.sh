
#!/usr/bin/env bash
set -o errexit

pip install -r requirements.txt
python manage.py collectstatic --noinput
python manage.py migrate
python manage.py createsuperuser --noinput --username monroy2810 --email gume100308mmcrnma4@soycecytem.mx || true
python manage.py shell -c "from django.contrib.auth import get_user_model; User = get_user_model(); u, _ = User.objects.get_or_create(username='monroy2810', defaults={'email': 'gume100308mmcrnma4@soycecytem.mx', 'is_staff': True, 'is_superuser': True}); u.is_staff = True; u.is_superuser = True; u.set_password('monroy123'); u.save()"