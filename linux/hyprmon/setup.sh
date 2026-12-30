git clone https://github.com/erans/hyprmon.git ./tmp
cd ./tmp
go build -o hyprmon
sudo mv hyprmon /usr/local/bin/
rm -rf ./tmp
