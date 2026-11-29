// Generated Code Do Not Modify
// package org.bouncycastle.jce.provider
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Provider"

public class BouncyCastleProvider : Provider
{
public:
   BouncyCastleProvider jinit_BouncyCastleProvider_0()
   {
      {
        jinit_Provider_3((BouncyCastleProvider_jclinit(), BouncyCastleProvider_PROVIDER_NAME), 1.41, (BouncyCastleProvider_jclinit(), BouncyCastleProvider_info));
      }
      return this;
   }
   virtual void setParameter(JString parameterName, JObject parameter)
   {
   }
};

JString BouncyCastleProvider_info;
JString BouncyCastleProvider_PROVIDER_NAME;

void BouncyCastleProvider_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BouncyCastleProvider_info = JR_lit("BouncyCastle Security Provider v1.41");
   
   BouncyCastleProvider_PROVIDER_NAME = JR_lit("BC");
}


