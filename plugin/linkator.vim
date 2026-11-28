" ============================================================================================================
" LINKATOR
" ============================================================================================================
" Collections of functions to generate and insert links
"
" ............................................................................................................
" Insert Relatives Links: S
"  - fun g:CreateRelativeLink(target,source)   -> Return a relative link of source from target
"  - fun g:RelativeLinkAtCursor(target,source) -> Add relative link to next line (new line)
"  - fun g:RelativeLinkEndLine(target,source)  -> Add relative link to end of actual line (append)
"  - fun g:RelativeLinkNextLine(target,source) -> Add relative link to the cursor location (insertion)
"
" TODO:
" - [ ] Create a path checker (valid path or not)
" - [ ] FIX: should handle case of same path for both target and source arguments
" - [ ] Add check step and return usage and error message...
" ............................................................................................................
 
" =[ FUNCTIONS ]==============================================================================================
" -[ g:CreateRelativeLink(target, source) ]-------------------------------------------------------------------
" Return a relative link of source from target
function! g:CreateRelativeLink(target, source)
    " use simplify(fnamemodify(...)) to clean files path
    let l:target = simplify(fnamemodify(a:target, ':p'))
    let l:source = simplify(fnamemodify(a:source, ':p:h'))
    " split by '/'
    let l:target_parts = split(substitute(l:target, '^/', '', ''), '/')
    let l:source_parts = split(substitute(l:source, '^/', '', ''), '/')
    " get lists length
    let l:tar_lst_len=len(target_parts)
    let l:src_lst_len=len(source_parts)
    " count how much folders in commun then build res
    let i = 0
    while i < l:tar_lst_len && i < l:src_lst_len && l:target_parts[i] ==# l:source_parts[i]
        let i += 1
    endwhile
    " build relative path
    let l:res = repeat('../', l:src_lst_len - i) . join(l:target_parts[i:], '/')
    return l:res
endfunction

" -[ g:RelativeLinkNextLine() ]-------------------------------------------------------------------------------
" Add relative link to next line (new line)
function! g:RelativeLinkNextLine(target, source)
    let l:relat_path = g:CreateRelativeLink(a:target, a:source)
    let l:link = '['. l:relat_path . '](' . l:relat_path . ')'
    call append(line('.'), l:link)
endfunction

" -[ g:RelativeLinkEndLine() ]--------------------------------------------------------------------------------
" Add relative link to end of actual line (append)
function! g:RelativeLinkEndLine(target, source)
    let l:relat_path = g:CreateRelativeLink(a:target, a:source)
    let l:link = '['. l:relat_path . '](' . l:relat_path . ')'
    call setline('.', getline('.') . l:link)
endfunction

" -[ g:RelativeLinkAtCursor() ]-------------------------------------------------------------------------------
"  Add relative link at the cursor location (insertion)
function! g:RelativeLinkAtCursor(target, source)
    let l:relat_path = g:CreateRelativeLink(a:target, a:source)
    let l:link = '['. l:relat_path . '](' . l:relat_path . ')'
    let l:line = getline('.')
    let l:col = col('.') - 1
    call setline('.', strpart(l:line, 0 , l:col) . l:link . strpart(l:line, l:col))
endfunction

" =[ MAPPINGS ]===============================================================================================
nnoremap <leader>L :<C-u>call g:RelativeLinkAtCursor(@+,@%)<CR>
vnoremap <leader>L :<C-u>call g:SurroundVisualSelection("[", "](" . g:CreateRelativeLink(@+, @%) . ")")<CR>
