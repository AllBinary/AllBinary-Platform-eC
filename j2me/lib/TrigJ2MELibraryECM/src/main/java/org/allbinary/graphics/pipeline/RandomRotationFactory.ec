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
import "AngleFactory"
import "BasicGraphicsPipeline"
import "BasicArrayList"

public class RandomRotationFactory : JObject
{
public:
   MyRandomFactory myRandomFactory;
   AngleFactory angleFactory;

   void jfields_RandomRotationFactory()
   {
    this.myRandomFactory = MyRandomFactory_getInstance();
    this.angleFactory = AngleFactory_getInstance();
   }

   RandomRotationFactory jinit_RandomRotationFactory_0()
   {
      jinit_JObject_0();
      jfields_RandomRotationFactory();
      return this;
   }
   virtual BasicArrayList getInstanceList(BasicArrayList vector, int howMuch)
   {
        BasicGraphicsPipeline graphicsPipe;
        graphicsPipe = (BasicGraphicsPipeline { }).jinit_BasicGraphicsPipeline_1(vector);
        graphicsPipe.createMatrix();
        graphicsPipe.rotateToAngle(this.angleFactory.getAt(this.getNextRandomAngle(howMuch)));
        return graphicsPipe.getMatrix();
   }
   virtual int getNextRandomAngle(int howMuch)
   {
        return this.myRandomFactory.getNextInt(howMuch * 10);
   }
};

RandomRotationFactory RandomRotationFactory_instance;

void RandomRotationFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   RandomRotationFactory_instance = (RandomRotationFactory { }).jinit_RandomRotationFactory_0();
}

RandomRotationFactory RandomRotationFactory_getInstance()
{
        return (RandomRotationFactory_jclinit(), RandomRotationFactory_instance);
}


