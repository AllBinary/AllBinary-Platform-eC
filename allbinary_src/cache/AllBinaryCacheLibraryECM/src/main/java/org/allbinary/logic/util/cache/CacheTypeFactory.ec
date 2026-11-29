// Generated Code Do Not Modify
// package org.allbinary.logic.util.cache
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CacheType"
import "StringUtil"

public class CacheTypeFactory : JObject
{
public:
   CacheType NO_CACHE;
   CacheType CACHE;
   CacheType SET;
   CacheType CACHE_VECTOR;

   void jfields_CacheTypeFactory()
   {
      StringUtil jtemp1;
      StringUtil jtemp2;
      StringUtil jtemp3;
      StringUtil jtemp4;
      StringUtil jtemp5;
      StringUtil jtemp6;
      StringUtil jtemp7;
    jtemp1 = StringUtil_getInstance();
    jtemp2 = StringUtil_getInstance();
    this.NO_CACHE = (CacheType { }).jinit_CacheType_2(jtemp1.EMPTY_STRING, jtemp2.EMPTY_STRING);
    jtemp3 = StringUtil_getInstance();
    jtemp4 = StringUtil_getInstance();
    this.CACHE = (CacheType { }).jinit_CacheType_2(jtemp3.EMPTY_STRING, jtemp4.EMPTY_STRING);
    jtemp5 = StringUtil_getInstance();
    this.SET = (CacheType { }).jinit_CacheType_2(jtemp5.EMPTY_STRING, JR_lit("Set"));
    jtemp6 = StringUtil_getInstance();
    jtemp7 = StringUtil_getInstance();
    this.CACHE_VECTOR = (CacheType { }).jinit_CacheType_2(jtemp6.EMPTY_STRING, jtemp7.EMPTY_STRING);
   }

   CacheTypeFactory jinit_CacheTypeFactory_0()
   {
      jinit_JObject_0();
      jfields_CacheTypeFactory();
      return this;
   }
};

CacheTypeFactory CacheTypeFactory_instance;

void CacheTypeFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   CacheTypeFactory_instance = (CacheTypeFactory { }).jinit_CacheTypeFactory_0();
}

CacheTypeFactory CacheTypeFactory_getInstance()
{
        return (CacheTypeFactory_jclinit(), CacheTypeFactory_instance);
}


