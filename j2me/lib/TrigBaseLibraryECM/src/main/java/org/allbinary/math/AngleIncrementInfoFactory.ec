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
// package org.allbinary.math
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AngleIncrementInfo"
import "AngleFactory"

public class AngleIncrementInfoFactory : JObject
{
public:
   AngleIncrementInfo * angleIncrementInfo;

   void jfields_AngleIncrementInfoFactory()
   {
      AngleFactory jtemp1;
    jtemp1 = AngleFactory_getInstance();
    this.angleIncrementInfo = ((AngleIncrementInfo *) JR_newArray(sizeof(AngleIncrementInfo), ((int) jtemp1.TOTAL_ANGLE)));
   }

   AngleIncrementInfoFactory jinit_AngleIncrementInfoFactory_0()
   {
      jinit_JObject_0();
      jfields_AngleIncrementInfoFactory();
      return this;
   }
   virtual AngleIncrementInfo getAt(short angleIncrement)
   {
        int halfAngleIncrement;
        AngleIncrementInfo angleIncrementInfo;
        AngleIncrementInfo angleIncrementInfoCanBeNull;
        halfAngleIncrement = (((int) angleIncrement) >> 1);
        angleIncrementInfo = null;
        angleIncrementInfoCanBeNull = this.angleIncrementInfo[JR_index((void *)(this.angleIncrementInfo), halfAngleIncrement)];
        if (angleIncrementInfoCanBeNull == null) {
            angleIncrementInfo = (AngleIncrementInfo { }).jinit_AngleIncrementInfo_1(angleIncrement);
            this.angleIncrementInfo[JR_index((void *)(this.angleIncrementInfo), halfAngleIncrement)] = angleIncrementInfo;
            return angleIncrementInfo;
        } else {
            angleIncrementInfo = angleIncrementInfoCanBeNull;
        }
        return angleIncrementInfo;
   }
};

AngleIncrementInfoFactory AngleIncrementInfoFactory_instance;

void AngleIncrementInfoFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AngleIncrementInfoFactory_instance = (AngleIncrementInfoFactory { }).jinit_AngleIncrementInfoFactory_0();
}

AngleIncrementInfoFactory AngleIncrementInfoFactory_getInstance()
{
        return (AngleIncrementInfoFactory_jclinit(), AngleIncrementInfoFactory_instance);
}


