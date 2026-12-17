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
// package org.allbinary.game.layer.resources
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "StringMaker"
import "StringUtil"
import "GameConfigurationCentral"
import "SIZE"
import "CommonStrings"
import "GameGraphicsResourceUtil"

public class BasicGameResources : JObject
{
public:
   LogUtil logUtil;
   JString RESOURCE;
   JString RESOURCE_DESTROY;

   void jfields_BasicGameResources()
   {
      StringUtil jtemp1;
      StringUtil jtemp2;
    this.logUtil = LogUtil_getInstance();
    jtemp1 = StringUtil_getInstance();
    this.RESOURCE = jtemp1.EMPTY_STRING;
    jtemp2 = StringUtil_getInstance();
    this.RESOURCE_DESTROY = jtemp2.EMPTY_STRING;
   }
   BasicGameResources jinit_BasicGameResources_0()
   {
      jinit_JObject_0();
      jfields_BasicGameResources();
      {
      }
      return this;
   }
   virtual void init(JString ROOT, JString * SIZE)
   {
      Integer jtemp3;
      GameConfigurationCentral jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp7;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            int scale;
            jtemp4 = GameConfigurationCentral_getInstance();
            jtemp3 = jtemp4.SCALE.getValue();
            scale = jtemp3.intValue();
            if (scale > 1 && scale - 1 < JR_len(SIZE)) {
                this.append(ROOT, SIZE[JR_index((void *)(SIZE), scale - 1)]);
            } else {
                jtemp7 = (StringMaker { }).jinit_StringMaker_0();
                jtemp6 = jtemp7.append(JR_lit("Invalid Value: "));
                jtemp5 = jtemp6.appendint(scale);
                JR_throw((Exception { }).jinit_Exception_1(jtemp5.toString()));
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.INIT, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void append(JString ROOT, JString sizeString)
   {
        JString DESTROY;
        JString string;
        DESTROY = JR_lit("_destroy");
        string = this.getString();
        (BasicGameResources_jclinit(), BasicGameResources_stringBuffer).delete_(0, (BasicGameResources_jclinit(), BasicGameResources_stringBuffer).length());
        (BasicGameResources_jclinit(), BasicGameResources_stringBuffer).append(ROOT);
        (BasicGameResources_jclinit(), BasicGameResources_stringBuffer).append(string);
        (BasicGameResources_jclinit(), BasicGameResources_stringBuffer).append(sizeString);
        this.RESOURCE = (BasicGameResources_jclinit(), BasicGameResources_stringBuffer).toString();
        (BasicGameResources_jclinit(), BasicGameResources_stringBuffer).delete_(0, (BasicGameResources_jclinit(), BasicGameResources_stringBuffer).length());
        (BasicGameResources_jclinit(), BasicGameResources_stringBuffer).append(ROOT);
        (BasicGameResources_jclinit(), BasicGameResources_stringBuffer).append(DESTROY);
        (BasicGameResources_jclinit(), BasicGameResources_stringBuffer).append(string);
        (BasicGameResources_jclinit(), BasicGameResources_stringBuffer).append(sizeString);
        this.RESOURCE_DESTROY = (BasicGameResources_jclinit(), BasicGameResources_stringBuffer).toString();
   }
   virtual JString getString()
   {
      GameGraphicsResourceUtil jtemp8;
        jtemp8 = GameGraphicsResourceUtil_getInstance();
        return jtemp8.getName();
   }
};

StringMaker BasicGameResources_stringBuffer;

void BasicGameResources_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BasicGameResources_stringBuffer = (StringMaker { }).jinit_StringMaker_0();
}


