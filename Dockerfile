FROM runpod/queue:py3.11-latest

RUN echo "bench queue run 10" > /bench_run


# Install dependencies (runpod is already in the base image)
COPY requirements.txt /requirements.txt
RUN pip install --no-cache-dir -r /requirements.txt

# Add files
COPY handler.py /handler.py

# Run the handler
CMD ["python", "-u", "/handler.py"]
