# Образ для запуска проекта анализа данных в Jupyter
FROM python:3.11-slim

# Системные библиотеки, нужные numpy/matplotlib
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Сначала зависимости — для кэширования слоёв
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Затем весь проект
COPY . .

EXPOSE 8888

# Запуск JupyterLab без токена/пароля для удобного локального доступа
CMD ["jupyter", "lab", "--ip=0.0.0.0", "--port=8888", "--no-browser", \
     "--allow-root", "--ServerApp.token=", "--ServerApp.password=", \
     "--ServerApp.root_dir=/app"]
