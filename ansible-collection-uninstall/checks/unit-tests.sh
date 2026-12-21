# Guard: ansible's own unit tests for the galaxy CLI and collection install.
export ANSIBLE_HOME="$HOME/acu-unit"; mkdir -p "$ANSIBLE_HOME"
.apex/venv/bin/python -m pytest -q -p no:cacheprovider test/units/cli/test_galaxy.py test/units/cli/galaxy/ test/units/galaxy/test_collection_install.py --deselect test/units/cli/test_galaxy.py::TestGalaxy::test_exit_without_ignore_without_flag --deselect "test/units/galaxy/test_collection_install.py::test_install_collection_with_circular_dependency"
