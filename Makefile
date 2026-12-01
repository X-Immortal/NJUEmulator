_default:
	@echo "Please run 'make' under subprojects."

count: 
	find . -name "*.[ch]" | xargs grep -v "^\s*$$" | wc -l

.PHONY: _default count
