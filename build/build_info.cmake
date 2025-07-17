
execute_process(
COMMAND git rev-parse --abbrev-ref HEAD
WORKING_DIRECTORY "/users/FrossRun/srsRAN_Project_jbpf"
OUTPUT_VARIABLE GIT_BRANCH
OUTPUT_STRIP_TRAILING_WHITESPACE
)

execute_process(
COMMAND git log -1 --format=%h
WORKING_DIRECTORY "/users/FrossRun/srsRAN_Project_jbpf"
OUTPUT_VARIABLE GIT_COMMIT_HASH
OUTPUT_STRIP_TRAILING_WHITESPACE
)

message(STATUS "Generating build information")
configure_file(
  /users/FrossRun/srsRAN_Project_jbpf/lib/support/versioning/hashes.h.in
  /users/FrossRun/srsRAN_Project_jbpf/build/hashes.h
)
