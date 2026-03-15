#include "shortcode.h"
#include <string.h>

//base62 character table:total 62 characters
static const char BASE62[]=
"0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ";


void id_to_shortcode(uint64_t id, char *out,size_t out_size){
    if (out_size<2){
        if (out_size>=1) out[0]='\0';
        return;
    }

    uint64_t num=id+1;//Add 1 to avoid 0%62=0,0/62=0 error

    char temp[12];
    int len=0;

    while(num>0){
        temp[len++]=BASE62[num%62];
        num/=62;
    }

    int write_len=len;
    if ((size_t)write_len>=out_size){
        write_len=(int)out_size-1;
    }

    for(int i=0;i<write_len;i++){
        out[i]=temp[len-1-i];
    }

    out[write_len]='\0';
}

uint64_t shortcode_to_id(const char *code){
    uint64_t result=0;

    for(int i=0;code[i]!='\0';i++){
        char c=code[i];
        int value;

        if (c>='0' && c<='9'){
            value=c-'0'; // '0' -> 0 ,'9'->9
        }else if (c>='a' && c<='z'){
            value=c-'a'+10; //'a'->10, ..',z'->35
        }else if (c>='A' && c<='Z'){
            value = c-'A'+36; //'A'->36, ..'Z'->61
        }else{
            value=0; //invalid char
        }

        
        result=result*62+value;
    }

    return result-1;
}