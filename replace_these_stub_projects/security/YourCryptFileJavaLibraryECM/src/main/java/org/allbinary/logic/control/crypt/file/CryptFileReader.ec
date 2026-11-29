// Generated Code Do Not Modify
// package org.allbinary.logic.control.crypt.file
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AbPath"
import "InputStream"

public class CryptFileReader : JObject
{
public:
   CryptFileReader jinit_CryptFileReader_2(JString decryptedExtension, JString encryptedExtension)
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual JString get_(AbPath fileAbPath)
   {
        return null;
   }
   virtual InputStream getInputStream(AbPath fileAbPath)
   {
        return null;
   }
};


void CryptFileReader_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


