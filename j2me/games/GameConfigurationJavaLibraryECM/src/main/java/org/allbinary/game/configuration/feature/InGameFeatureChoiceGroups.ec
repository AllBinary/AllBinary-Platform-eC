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
// package org.allbinary.game.configuration.feature
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StdUtil"
import "ABHashtable"
import "BasicArrayList"

public class InGameFeatureChoiceGroups : JObject
{
public:
   ABHashtable hashtable;

   void jfields_InGameFeatureChoiceGroups()
   {
      StdUtil jtemp1;
    jtemp1 = StdUtil_getInstance();
    this.hashtable = jtemp1.createHashtable();
   }
   InGameFeatureChoiceGroups jinit_InGameFeatureChoiceGroups_0()
   {
      jinit_JObject_0();
      jfields_InGameFeatureChoiceGroups();
      {
      }
      return this;
   }
   virtual ABHashtable get_()
   {
        return this.hashtable;
   }
   virtual void add(JString name, BasicArrayList list)
   {
        this.hashtable.put_2_ObjectObject(name, list);
   }
};

InGameFeatureChoiceGroups InGameFeatureChoiceGroups_gameFeatureChoiceGroupsExclusive;
InGameFeatureChoiceGroups InGameFeatureChoiceGroups_gameFeatureChoiceGroupsMultiple;

void InGameFeatureChoiceGroups_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   InGameFeatureChoiceGroups_gameFeatureChoiceGroupsExclusive = (InGameFeatureChoiceGroups { }).jinit_InGameFeatureChoiceGroups_0();
   
   InGameFeatureChoiceGroups_gameFeatureChoiceGroupsMultiple = (InGameFeatureChoiceGroups { }).jinit_InGameFeatureChoiceGroups_0();
}

InGameFeatureChoiceGroups InGameFeatureChoiceGroups_getExclusiveInstance()
{
        return (InGameFeatureChoiceGroups_jclinit(), InGameFeatureChoiceGroups_gameFeatureChoiceGroupsExclusive);
}

InGameFeatureChoiceGroups InGameFeatureChoiceGroups_getMultipleInstance()
{
        return (InGameFeatureChoiceGroups_jclinit(), InGameFeatureChoiceGroups_gameFeatureChoiceGroupsMultiple);
}


