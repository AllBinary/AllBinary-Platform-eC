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
// package org.allbinary.input.automation.module.game
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "MeteredGameObject"
import "MagicGameObjectInterface"
import "BufferedImage"
import "StringMaker"
import "CommonSeps"

public class MagicGameObject : MeteredGameObject
{
public:
   JString MP_LABEL;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "MagicGameObjectInterface") || !strcmp(jname, "MeteredGameObjectInterface") || MeteredGameObject::jimplements(jname);
   }

   void jfields_MagicGameObject()
   {
    this.MP_LABEL = JR_lit("MP:");
   }
   MagicGameObject jinit_MagicGameObject_4(BufferedImage * bufferedImage, Integer minX, Integer maxX, Integer y)
   {
      {
        jinit_MeteredGameObject_4((void *)(bufferedImage), minX, maxX, y);
        jfields_MagicGameObject();
      }
      return this;
   }
   virtual JString toString()
   {
      CommonSeps jtemp1;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        jtemp1 = CommonSeps_getInstance();
        stringBuffer.append(jtemp1.NEW_LINE);
        stringBuffer.append(this.MP_LABEL);
        stringBuffer.append(MeteredGameObject::toString());
        return stringBuffer.toString();
   }
};


void MagicGameObject_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


