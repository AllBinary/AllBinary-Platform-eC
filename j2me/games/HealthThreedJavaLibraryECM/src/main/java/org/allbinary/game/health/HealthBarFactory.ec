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
// package org.allbinary.game.health
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "OpenGLFeatureUtil"
import "HealthBar"
import "HealthBarTwodAnimation"
import "FeaturedAnimationInterfaceFactoryInterfaceFactory"
import "Health"
import "HealthBarAnimationInterfaceFactory"
import "AllBinaryLayer"

public class HealthBarFactory : JObject
{
public:

   HealthBarFactory jinit_HealthBarFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual HealthBar getInstance4(AllBinaryLayer layerInterface, Health healthInterface, int location, int direction)
   {
      OpenGLFeatureUtil jtemp1;
        jtemp1 = OpenGLFeatureUtil_getInstance();
        if (jtemp1.isAnyThreed()) {
            FeaturedAnimationInterfaceFactoryInterfaceFactory featuredAnimationInterfaceFactoryInterfaceFactory;
            HealthBarAnimationInterfaceFactory healthBarAnimationInterfaceFactory;
            featuredAnimationInterfaceFactoryInterfaceFactory = FeaturedAnimationInterfaceFactoryInterfaceFactory_getInstance();
            healthBarAnimationInterfaceFactory = ((HealthBarAnimationInterfaceFactory)(featuredAnimationInterfaceFactoryInterfaceFactory.get_((Health_jclinit(), Health_NAME))));
            return (HealthBar { }).jinit_HealthBar_4(layerInterface, healthInterface, healthBarAnimationInterfaceFactory.getInstanceByLocation(layerInterface, location), direction);
        } else {
            return (HealthBar { }).jinit_HealthBar_4(layerInterface, healthInterface, (HealthBarTwodAnimation { }).jinit_HealthBarTwodAnimation_2(layerInterface, location), direction);
        }
   }
};


void HealthBarFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


