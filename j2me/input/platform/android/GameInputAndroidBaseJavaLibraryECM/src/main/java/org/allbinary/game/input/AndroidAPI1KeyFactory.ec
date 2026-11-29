// Generated Code Do Not Modify
// package org.allbinary.game.input
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AndroidKeyFactory"
import "NullUtil"

public class AndroidAPI1KeyFactory : AndroidKeyFactory
{
public:
   AndroidAPI1KeyFactory jinit_AndroidAPI1KeyFactory_0()
   {
      jinit_AndroidKeyFactory_0();
      {
      }
      return this;
   }
};

JObject AndroidAPI1KeyFactory_instance;

void AndroidAPI1KeyFactory_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   AndroidAPI1KeyFactory_instance = jtemp1.NULL_OBJECT;
}

AndroidAPI1KeyFactory AndroidAPI1KeyFactory_getInstance()
{
      NullUtil jtemp2;
        jtemp2 = NullUtil_getInstance();
        if ((AndroidAPI1KeyFactory_jclinit(), AndroidAPI1KeyFactory_instance) == jtemp2.NULL_OBJECT) {
            AndroidAPI1KeyFactory_instance = (AndroidAPI1KeyFactory { }).jinit_AndroidAPI1KeyFactory_0();
        }
        return ((AndroidAPI1KeyFactory)((AndroidAPI1KeyFactory_jclinit(), AndroidAPI1KeyFactory_instance)));
}


