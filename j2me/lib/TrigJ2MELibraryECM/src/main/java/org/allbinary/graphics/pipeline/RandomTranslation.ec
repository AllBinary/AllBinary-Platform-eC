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
// package org.allbinary.graphics.pipeline
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "MyRandomFactory"
import "BasicGraphicsPipeline"
import "BasicArrayList"

public class RandomTranslation : JObject
{
public:

   RandomTranslation jinit_RandomTranslation_0()
   {
      jinit_JObject_0();
      return this;
   }
};


void RandomTranslation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

BasicArrayList RandomTranslation_getInstance2(BasicArrayList vector, int howMuch)
{
        MyRandomFactory myRandomFactory;
        int x;
        int y;
        BasicGraphicsPipeline graphicsPipe;
        myRandomFactory = MyRandomFactory_getInstance();
        x = -myRandomFactory.getNextInt(howMuch);
        y = myRandomFactory.getNextInt(howMuch);
        graphicsPipe = (BasicGraphicsPipeline { }).jinit_BasicGraphicsPipeline_1(vector);
        graphicsPipe.createMatrix();
        graphicsPipe.translate(x, y);
        return graphicsPipe.getMatrix();
}


