" Run from the repository root with vim -Nu NONE -i NONE -n -es -S test/horizontal.vim
set encoding=utf-8
source plugin/move.vim

call setline(1, 'hére')
execute "normal 0\<Plug>MoveCharRight"
call assert_equal('éhre', getline(1))
call assert_equal(3, col('.'))
execute "normal \<Plug>MoveCharLeft"
call assert_equal('hére', getline(1))

call setline(1, 'xé界z')
execute "normal 02\<Plug>MoveCharRight"
call assert_equal('é界xz', getline(1))

call setline(1, ['abéc', 'deéf'])
execute "normal 0\<C-v>lj\<Plug>MoveBlockRight\<Esc>"
call assert_equal(['éabc', 'édef'], getline(1, 2))

call setline(1, 'éxy')
execute "normal gg0l3\<Plug>MoveCharRight"
call assert_equal('éy  x', getline(1))

call setline(1, "xe\u0301z")
execute "normal gg0\<Plug>MoveCharRight"
call assert_equal("e\u0301xz", getline(1))

let g:move_past_end_of_line = 0
call setline(1, 'éaxb')
execute "normal gg0ll5\<Plug>MoveCharRight"
call assert_equal('éabx', getline(1))

if !empty(v:errors)
    call writefile(v:errors, '/dev/stderr')
    cquit
endif
qa!
