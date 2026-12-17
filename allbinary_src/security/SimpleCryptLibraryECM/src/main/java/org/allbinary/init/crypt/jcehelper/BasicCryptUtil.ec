/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
// package org.allbinary.init.crypt.jcehelper
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "TsUtil"
import "ByteArrayOutputStream"
import "ByteArrayInputStream"
import "InputStream"
import "CryptInterface"

public class BasicCryptUtil : JObject
{
public:
   LogUtil logUtil;
   TsUtil tsUtil;
   JString XML_START;

   void jfields_BasicCryptUtil()
   {
    this.logUtil = LogUtil_getInstance();
    this.tsUtil = TsUtil_getInstance();
    this.XML_START = JR_lit("<?xml");
   }

   BasicCryptUtil jinit_BasicCryptUtil_0()
   {
      jinit_JObject_0();
      jfields_BasicCryptUtil();
      return this;
   }
   virtual InputStream getDecryptedInputStream(InputStream inputStream, JObject cryptInterface)
   {
        ByteArrayOutputStream buffer;
        int ch;
        char * decrypted;
        JString decryptedString;
        int index;
        buffer = (ByteArrayOutputStream { }).jinit_ByteArrayOutputStream_0();
        ch = 0;
        while (true) {
            ch = inputStream.read_0();
            if (ch == -1) {
                break;
            }
            buffer.write(ch);
        }
        decrypted = (void *)(((char *)((void * (*)(void *, void *))JR_method(cryptInterface, "decrypt"))(cryptInterface, (void *)(buffer.toByteArray()))));
        decryptedString = JString_fromBytes((void *)(decrypted), 0, JR_len((void *)(decrypted)));
        index = decryptedString.indexOf_1(this.XML_START);
        if (index > 0) {
            decryptedString = decryptedString.substring_1(index);
        }
        return (ByteArrayInputStream { }).jinit_ByteArrayInputStream_1((void *)(this.tsUtil.getByteArray(decryptedString)));
   }
};

BasicCryptUtil BasicCryptUtil_instance;

void BasicCryptUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BasicCryptUtil_instance = (BasicCryptUtil { }).jinit_BasicCryptUtil_0();
}

BasicCryptUtil BasicCryptUtil_getInstance()
{
        return (BasicCryptUtil_jclinit(), BasicCryptUtil_instance);
}


