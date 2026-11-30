
#!/usr/bin/env bash
set -o errexit

pip install -r requirements.txt
python manage.py collectstatic --noinput
python manage.py migrate
python manage.py createsuperuser --noinput --username monroy2810 --email gume100308mmcrnma4@soycecytem.mx || true
python manage.py shell -c "from django.contrib.auth import get_user_model; User = get_user_model(); User.objects.filter(username='monroy2810').exists() or User.objects.create_superuser('monroy2810', 'gume100308mmcrnma4@soycecytem.mx', 'monroy2810')"