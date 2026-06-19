FROM jupyterhub/jupyterhub:5

RUN python -m pip install --no-cache-dir \
    jupyterlab \
    notebook \
    pandas \
    numpy \
    sqlalchemy \
    psycopg2-binary \
    boto3 \
    s3fs \
    pyarrow \
    scikit-learn \
    matplotlib \
    seaborn \
    scipy \
    joblib

RUN useradd -m -s /bin/bash student \
    && echo "student:student" | chpasswd \
    && mkdir -p /home/student/work \
    && chown -R student:student /home/student

COPY jupyterhub_config.py /srv/jupyterhub/jupyterhub_config.py

WORKDIR /srv/jupyterhub

CMD ["jupyterhub", "-f", "/srv/jupyterhub/jupyterhub_config.py"]