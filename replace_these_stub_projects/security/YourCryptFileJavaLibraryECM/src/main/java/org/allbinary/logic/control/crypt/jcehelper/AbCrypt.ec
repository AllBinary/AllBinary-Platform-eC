/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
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
// package org.allbinary.logic.control.crypt.jcehelper
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class AbCrypt : JObject
{
public:
   AbCrypt jinit_AbCrypt_2(JString algorithm, JString key)
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual char * encrypt(char * array)
   {
        return null;
   }
   virtual char * decrypt(char * array)
   {
        return null;
   }
   virtual char * mutilate(char * array)
   {
        return null;
   }
};


void AbCrypt_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


