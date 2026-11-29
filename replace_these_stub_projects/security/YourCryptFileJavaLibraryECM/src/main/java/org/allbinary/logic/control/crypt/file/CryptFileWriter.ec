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
import "Document"

public class CryptFileWriter : JObject
{
public:
   CryptFileWriter jinit_CryptFileWriter_2(JString decryptedExtension, JString encryptedExtension)
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual void write(AbPath fileAbPath, Document document)
   {
   }
};


void CryptFileWriter_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


