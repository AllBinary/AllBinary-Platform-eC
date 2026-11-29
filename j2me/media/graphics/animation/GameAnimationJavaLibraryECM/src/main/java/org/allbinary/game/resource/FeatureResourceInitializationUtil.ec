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
// package org.allbinary.game.resource
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "FeaturedAnimationInterfaceFactoryInterfaceFactory"
import "FeaturedResourceFactory"
import "FeaturedResourceRelativeRelationshipFactory"

public class FeatureResourceInitializationUtil : JObject
{
public:
   LogUtil logUtil;

   void jfields_FeatureResourceInitializationUtil()
   {
    this.logUtil = LogUtil_getInstance();
   }

   FeatureResourceInitializationUtil jinit_FeatureResourceInitializationUtil_0()
   {
      jinit_JObject_0();
      jfields_FeatureResourceInitializationUtil();
      return this;
   }
   virtual void init(int level)
   {
      FeaturedResourceRelativeRelationshipFactory jtemp1;
        CommonStrings commonStrings;
        FeaturedResourceFactory featuredResourceFactory;
        commonStrings = CommonStrings_getInstance();
        this.logUtil.putF(commonStrings.START, this, commonStrings.INIT);
        featuredResourceFactory = FeaturedAnimationInterfaceFactoryInterfaceFactory_getInstance();
        featuredResourceFactory.init(level);
        jtemp1 = FeaturedResourceRelativeRelationshipFactory_getInstance();
        jtemp1.init(level);
   }
};

FeatureResourceInitializationUtil FeatureResourceInitializationUtil_instance;

void FeatureResourceInitializationUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   FeatureResourceInitializationUtil_instance = (FeatureResourceInitializationUtil { }).jinit_FeatureResourceInitializationUtil_0();
}

FeatureResourceInitializationUtil FeatureResourceInitializationUtil_getInstance()
{
        return (FeatureResourceInitializationUtil_jclinit(), FeatureResourceInitializationUtil_instance);
}


