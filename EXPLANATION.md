# Project Explanation

### What was the bug?
The project had two primary issues:
1. **ESM Import Errors**: Relative imports in TypeScript files were missing the mandatory `.js` extensions required by Node.js when using `NodeNext` module resolution.
2. **HttpClient Logic & Side Effects**: 
   - The `invalidToken` check logic in `HttpClient` was brittle; it would fail to set headers correctly if a valid plain-object token was provided.
   - The `request` method mutated the caller's `headers` object, causing unexpected side effects.

### Why did it happen?
1. **ESM Strictness**: Under `moduleResolution: NodeNext`, TypeScript enforces ESM rules where the import path must exactly match the relative path of the output file, including the extension.
2. **Logic Error**: The `instanceof OAuth2Token` check was used as a shortcut for validity. While it correctly identified the need to "materialize" a refreshed token, it didn't account for the fact that a plain object token might be valid but unhandled, and it mutated shared state (`opts.headers`).

### Why does your fix solve it?
1. **Extension Fix**: Adding `.js` to all relative imports satisfies the ESM resolution requirements.
2. **Side Effect Prevention**: Shallow copying `opts.headers` ensures the `HttpClient` remains stateless regarding the inputs it receives, preventing mutation of caller data.
3. **Robust Token Handling**: The current logic ensures that any non-class token (like a plain JSON object from a cache) is correctly identified as "invalid" for the internal class-based methods, forcing a refresh into a valid `OAuth2Token` instance.

### Edge Case Not Covered
**Concurrent Token Refresh**: If multiple requests are initiated simultaneously while the token is expired, `HttpClient` will trigger multiple redundant refresh calls. A production implementation should use a "refresh promise" to serialize these requests.
