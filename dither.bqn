
# stbi_uc *stbi_load(char const *filename, int *x, int *y, int *channels_in_file, int desired_channels);
stbi_load ← "stb_image.so" •FFI "*u8"‿"stbi_load"‿"*u8:c8"‿"&i32"‿"&i32"‿"&i32"‿"i32"

# void stbi_image_free(void *retval_from_stbi_load);
# stbi_image_free ← "stb_image.so" •FFI ""‿"stbi_image_free"‿">*"

a‿⟨w⟩‿⟨h⟩‿n ← Stbi_load "input.png"‿⟨0⟩‿⟨0⟩‿⟨0⟩‿4
img←w‿h‿4⥊(a.Read⊑)¨↕w×h×4

{
    y‿x ← 𝕩
    old ← y⊏x⊏img
    color_index ← (+´old)>255×4÷2
    new ← color_index⊑⟨0,0,0,255⟩‿⟨255,255,255,255⟩
    err ← old-new
    img new               ⌾( y   ⊏ x   ⊏⊢)↩
    img (0⌈255⌊⊢+err×7÷16)⌾( y   ⊏(x+1)⊏⊢)↩
    img (0⌈255⌊⊢+err×3÷16)⌾((y+1)⊏(x-1)⊏⊢)↩
    img (0⌈255⌊⊢+err×5÷16)⌾((y+1)⊏ x   ⊏⊢)↩
    img (0⌈255⌊⊢+err×1÷16)⌾((y+1)⊏(x+1)⊏⊢)↩
    ⋄@
}¨(↕h-1)⋈⌜1+↕(w-2)

# TODO: I can't be bothered to save/free
#       It's like twice slower than Julia and ∞ times slower than C anyway
# Stbi_image_free a
