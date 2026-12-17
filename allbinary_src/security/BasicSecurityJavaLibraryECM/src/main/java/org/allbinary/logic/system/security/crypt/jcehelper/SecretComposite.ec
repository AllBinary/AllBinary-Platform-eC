/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.crypt.jcehelper
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BaseSecretComposite"
import "ByteUtil"
import "Cipher"
import "SecretKey"

public class SecretComposite : BaseSecretComposite
{
public:
   ByteUtil byteUtil;
   Cipher cipher;
   SecretKey secretKey;
   char * key;

   void jfields_SecretComposite()
   {
    this.byteUtil = ByteUtil_getInstance();
   }
   SecretComposite jinit_SecretComposite_3(SecretKey secretKey, Cipher cipher, char * key)
   {
      jinit_BaseSecretComposite_0();
      jfields_SecretComposite();
      {
        this.secretKey = secretKey;
        this.cipher = cipher;
        this.key = key;
      }
      return this;
   }
   virtual char * encrypt(char * array)
   {
        array = (void *)(this.mutilate((void *)(array)));
        this.cipher.init(Cipher_ENCRYPT_MODE, this.secretKey);
        return this.cipher.doFinal((void *)(array));
   }
   virtual char * decrypt(char * array)
   {
        this.cipher.init(Cipher_DECRYPT_MODE, this.secretKey);
        return this.mutilate(this.cipher.doFinal((void *)(array)));
   }
   char * mutilate(char * array)
   {
        { int index; for (index = 0; index < JR_len(this.key); index++) {
            char value;
            value = this.key[JR_index((void *)(this.key), index)];
            if (((int) value) < 8 && ((int) value) > 0) {
                array = (void *)(this.byteUtil.xorByte((void *)(array), ((int) value)));
            }
        } }
        return array;
   }
};


void SecretComposite_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


