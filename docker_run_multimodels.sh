PORT=${PORT:-7001}

mkdir -p ./ovms-cache
docker run --name ovms-unified --user $(id -u):$(id -g) --device /dev/dri --group-add=$(stat -c "%g" /dev/dri/render* | head -n 1) --rm -p $PORT:$PORT -v $(pwd)/models:/models:ro -v $(pwd)/ovms-cache:/cache:rw openvino/model_server:weekly --rest_port $PORT --config_path /models/config.json  --cache_dir /cache --file_system_poll_wait_seconds 0 --file_system_poll_wait_seconds 5 --idle_unload_timeout_seconds 25
