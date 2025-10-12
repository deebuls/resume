#!/bin/bash

# build_resume.sh - Resume building script with multiple styles

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Function to check if required tools are installed
check_dependencies() {
    print_status "Checking dependencies..."
    
    if ! command -v pandoc &> /dev/null; then
        print_error "pandoc is not installed. Please install it first."
        echo "  Ubuntu/Debian: sudo apt-get install pandoc"
        echo "  macOS: brew install pandoc"
        echo "  Windows: https://pandoc.org/installing.html"
        exit 1
    fi
    
    if ! command -v xelatex &> /dev/null && ! command -v pdflatex &> /dev/null; then
        print_error "LaTeX engine not found. Please install TeX Live or similar."
        echo "  Ubuntu/Debian: sudo apt-get install texlive-full"
        echo "  macOS: brew install --cask mactex"
        exit 1
    fi
    
    print_success "All dependencies found"
}

# Function to build resume with specific style
build_resume() {
    local style=$1
    local input_file="resume.md"
    local style_file="${style}-resume.yaml"
    local output_file="resume_${style}.pdf"
    
    print_status "Building resume with ${style} style..."
    
    if [[ ! -f "$input_file" ]]; then
        print_error "Resume file '$input_file' not found!"
        return 1
    fi
    
    if [[ ! -f "$style_file" ]]; then
        print_error "Style file '$style_file' not found!"
        return 1
    fi
    
    # Determine LaTeX engine to use
    local latex_engine="xelatex"
    if ! command -v xelatex &> /dev/null; then
        latex_engine="pdflatex"
        print_warning "Using pdflatex instead of xelatex (some fonts may not work)"
    fi
    
    # Build the resume
    pandoc "$input_file" \
        --metadata-file="$style_file" \
        --pdf-engine="$latex_engine" \
        --output="$output_file" \
        2>/dev/null
    
    if [[ $? -eq 0 ]]; then
        print_success "Generated: $output_file"
        cp $output_file DeebulNairResume.pdf
        return 0
    else
        print_error "Failed to generate $output_file"
        
        # Try with verbose output for debugging
        print_status "Attempting build with verbose output..."
        pandoc "$input_file" \
            --metadata-file="$style_file" \
            --pdf-engine="$latex_engine" \
            --output="$output_file" \
            --verbose
        return 1
    fi
}

# Function to build all styles
build_all() {
    local styles=("modern" "classic" "creative")
    local success_count=0
    
    for style in "${styles[@]}"; do
        if build_resume "$style"; then
            ((success_count++))
        fi
        echo
    done
    
    print_status "Built $success_count out of ${#styles[@]} resume styles"
    
    if [[ $success_count -eq ${#styles[@]} ]]; then
        print_success "All resumes generated successfully!"
    else
        print_warning "Some resumes failed to generate. Check the output above for details."
    fi
}

# Function to preview resume (open PDF)
preview_resume() {
    local style=$1
    local pdf_file="resume_${style}.pdf"
    
    if [[ ! -f "$pdf_file" ]]; then
        print_error "Resume '$pdf_file' not found. Build it first."
        return 1
    fi
    
    print_status "Opening $pdf_file..."
    
    # Open PDF with system default viewer
    if command -v xdg-open &> /dev/null; then
        xdg-open "$pdf_file"
    elif command -v open &> /dev/null; then
        open "$pdf_file"
    elif command -v start &> /dev/null; then
        start "$pdf_file"
    else
        print_error "Cannot open PDF automatically. Please open $pdf_file manually."
        return 1
    fi
}

# Function to clean generated files
clean() {
    print_status "Cleaning generated files..."
    rm -f resume_*.pdf
    rm -f *.aux *.log *.out *.fdb_latexmk *.fls *.synctex.gz
    print_success "Cleaned up generated files"
}

# Function to show help
show_help() {
    echo "Resume Builder Script"
    echo
    echo "Usage: $0 [COMMAND] [OPTIONS]"
    echo
    echo "Commands:"
    echo "  build <style>    Build resume with specific style (modern/classic/creative)"
    echo "  all              Build resume with all available styles"
    echo "  preview <style>  Open generated PDF for preview"
    echo "  clean            Remove generated files"
    echo "  help             Show this help message"
    echo
    echo "Examples:"
    echo "  $0 build modern       # Build modern style resume"
    echo "  $0 all               # Build all styles"
    echo "  $0 preview classic   # Preview classic style"
    echo "  $0 clean            # Clean generated files"
    echo
    echo "Available styles:"
    echo "  modern     - Clean, modern design with sans-serif fonts"
    echo "  classic    - Traditional professional layout with serif fonts"
    echo "  creative   - Bold, colorful design with creative elements"
}

# Main script logic
main() {
    case "${1:-help}" in
        "build")
            if [[ -z "$2" ]]; then
                print_error "Please specify a style: modern, classic, or creative"
                echo "Usage: $0 build <style>"
                exit 1
            fi
            
            case "$2" in
                "modern"|"classic"|"creative")
                    check_dependencies
                    build_resume "$2"
                    ;;
                *)
                    print_error "Invalid style '$2'. Available: modern, classic, creative"
                    exit 1
                    ;;
            esac
            ;;
        "all")
            check_dependencies
            build_all
            ;;
        "preview")
            if [[ -z "$2" ]]; then
                print_error "Please specify a style to preview"
                exit 1
            fi
            preview_resume "$2"
            ;;
        "clean")
            clean
            ;;
        "help"|"-h"|"--help")
            show_help
            ;;
        *)
            print_error "Unknown command '$1'"
            echo
            show_help
            exit 1
            ;;
    esac
}

# Run main function with all arguments
main "$@"
