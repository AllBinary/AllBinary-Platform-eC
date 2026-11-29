// Generated Code Do Not Modify
// package org.allbinary.logic.control.crypt
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class SuperCrypt : JObject
{
public:
   SuperCrypt jinit_SuperCrypt_1(int key)
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual JString encrypt(JString value)
   {
        return null;
   }
   virtual JString decrypt(JString value)
   {
        return null;
   }
};

int SuperCrypt_KEYMAX = 0;

void SuperCrypt_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


