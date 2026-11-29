/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
import "CryptInterface"

public class NoCrypt : JObject
{
public:

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "CryptInterface") || JObject::jimplements(jname);
   }

   NoCrypt jinit_NoCrypt_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual char * encrypt(char * array)
   {
        return array;
   }
   virtual char * decrypt(char * array)
   {
        return array;
   }
};


void NoCrypt_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


