case "$1" in 
    code)
        check.bash
        echo "Running checks..."
        ;;
    publish)
        publish-check.bash
        echo "Running cargo publish checks..."
    ;;
    *)
        check.bash
        publish-check.bash
        echo "Running all tests and checks..."
    ;;
esac
    
