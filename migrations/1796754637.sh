echo "Updating keyboard configuration..."
echo "Installing config files..."
export OMARCHY_PATH="$HOME/.local/share/omarchy"
export CONFIG_PATH="$HOME/.config"
export KEYD_PATH="/etc/keyd"

mkdir -p $CONFIG_PATH/xkb/rules
mkdir -p $CONFIG_PATH/xkb/symbols

cp $OMARCHY_PATH/config/xkb/rules/evdev  $CONFIG_PATH/xkb/rules/evdev
cp $OMARCHY_PATH/config/xkb/symbols/kog  $CONFIG_PATH/xkb/symbols/kog
cp $OMARCHY_PATH/config/xkb/symbols/inet $CONFIG_PATH/xkb/symbols/inet

sudo cp $OMARCHY_PATH/default/keyd/common.conf   $KEYD_PATH/common.conf
sudo cp $OMARCHY_PATH/default/keyd/code.conf     $KEYD_PATH/code.conf
sudo cp $OMARCHY_PATH/default/keyd/macbook.conf  $KEYD_PATH/macbook.conf
sudo cp $OMARCHY_PATH/default/keyd/launch.conf   $KEYD_PATH/launch.conf

echo "Reloading Hyprland..."
hyprctl reload

echo "Restarting keyd..."
sudo systemctl restart keyd

echo "Keyboard configuration updated."
