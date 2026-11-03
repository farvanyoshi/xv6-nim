## Shared by kernel/, user/ and mkfs/. Target-specific settings live in each
## directory's own config.nims (kernel/ is bare-metal RISC-V; mkfs/ is a host tool).

import std/os

switch("path", thisDir())  # lets any module `import kernel/...` or `import user/...`

# begin Nimble config (version 2)
when withDir(thisDir(), system.fileExists("nimble.paths")):
  include "nimble.paths"
# end Nimble config
