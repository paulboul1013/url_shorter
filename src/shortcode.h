#pragma once

#include <stdint.h> //uint64_t
#include <stddef.h> //size_t

//convert number id into the Base62 short code
//id : the number id to convert
//out: the buffer store the short code
//out_size: buffer size(include end of '\0')
void id_to_shortcode(uint64_t id, char *out,size_t out_size);

//convert base62 short code turn back into number id
//code: short code strings ("1","a","A","10")
//return: mapping number id
uint64_t shortcode_to_id(const char *code);



