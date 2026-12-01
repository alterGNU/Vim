" ============================================================================================================
" Surround Visual Selection
" ============================================================================================================
"
" Fun, cmd and augroup that surround text with prefixe and suffixe: <pref><text><suff>
"
"
" TODO:
"   - [ ] Create a command
"   - [ ] Use a dictionnary instead of multiple mappings
" ============================================================================================================

" ============================================================================================================
" FUNCTIONS
" ============================================================================================================

" -[ g:SurroundVisualSelection ]------------------------------------------------------------------------------
function! g:SurroundVisualSelection(pref, suff) abort
    let start = getpos("'<")
    let end = getpos("'>")
    " Insert prefixe before selection
    call setpos('.', start)
    execute "normal! i" . a:pref
    " Insert suffixe after selection
    let end[2] += strlen(a:pref)
    call setpos('.', end)
    execute "normal! a" . a:suff
endfunction

" ============================================================================================================
" MAPPING
" ============================================================================================================
vnoremap <leader>s[ :<C-u>call g:SurroundVisualSelection("[", "]")<CR>
vnoremap <leader>s[[ :<C-u>call g:SurroundVisualSelection("[[", "]]")<CR>
vnoremap <leader>s( :<C-u>call g:SurroundVisualSelection("(", ")")<CR>
vnoremap <leader>s{ :<C-u>call g:SurroundVisualSelection("{", "}")<CR>
vnoremap <leader>s' :<C-u>call g:SurroundVisualSelection("'", "'")<CR>
vnoremap <leader>s` :<C-u>call g:SurroundVisualSelection("`", "`")<CR>
vnoremap <leader>s" :<C-u>call g:SurroundVisualSelection('"', '"')<CR>
vnoremap <leader>s* :<C-u>call g:SurroundVisualSelection("*", "*")<CR>
vnoremap <leader>s** :<C-u>call g:SurroundVisualSelection("**", "**")<CR>
vnoremap <leader>s_ :<C-u>call g:SurroundVisualSelection("_", "_")<CR>
vnoremap <leader>s__ :<C-u>call g:SurroundVisualSelection("__", "__")<CR>
vnoremap <leader>s/* :<C-u>call g:SurroundVisualSelection("/*", "*/")<CR>
vnoremap <leader>s/** :<C-u>call g:SurroundVisualSelection("/**", "**/")<CR>
vnoremap <leader>s: :<C-u>call g:SurroundVisualSelection(":", ":")<CR>
