# Scan the entire project
rubocop

# Check a single file
rubocop app/models/user.rb

# Scan a directory
rubocop lib/

# ----

rubocop -a
rubocop -A

# ----

# Check a single file
standardrb my_application.rb

# Scan a directory
standardrb lib/tools


standardrb my_application.rb --fix

# Single file
reek my_application.rb

# Directory
reek lib/tools

# Entire project
reek

# ----

Inspecting 6 file(s):
SSSSSS

product.rb -- 3 warnings:
[1]: IrresponsibleModule: Product has no descriptive comment
[6]: UtilityFunction: Product#apply_tax doesn't depend on instance state
[2]: UtilityFunction: Product#calculate_total doesn't depend on instance state

# ----

gem install flay
flay .
flay -f json -o flay-report.json .

# ----

Total score (lower is better) = 216

1) IDENTICAL code found in :defn (mass*2 = 80)
product.rb:16
order.rb:16

2) IDENTICAL code found in :defn (mass*2 = 72)
product.rb:8
order.rb:8

3) IDENTICAL code found in :defn (mass*2 = 64)
product.rb:2
order.rb:2

# ----

rubycritic
rubycritic -o html

# ----

brakeman --only-files my_application.rb
brakeman -p lib/tools
brakeman

# ----

Bundler-audit

# ----

bundle-audit
bundle-audit update
