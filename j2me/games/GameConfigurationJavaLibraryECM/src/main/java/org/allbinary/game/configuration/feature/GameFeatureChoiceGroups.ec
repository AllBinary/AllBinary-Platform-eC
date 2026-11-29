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

public class GameFeatureChoiceGroups : JObject
{
public:
   ABHashtable hashtable;

   void jfields_GameFeatureChoiceGroups()
   {
      StdUtil jtemp1;
    jtemp1 = StdUtil_getInstance();
    this.hashtable = jtemp1.createHashtable();
   }
   GameFeatureChoiceGroups jinit_GameFeatureChoiceGroups_0()
   {
      jinit_JObject_0();
      jfields_GameFeatureChoiceGroups();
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

GameFeatureChoiceGroups GameFeatureChoiceGroups_gameFeatureChoiceGroupsExclusive;
GameFeatureChoiceGroups GameFeatureChoiceGroups_gameFeatureChoiceGroupsMultiple;

void GameFeatureChoiceGroups_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GameFeatureChoiceGroups_gameFeatureChoiceGroupsExclusive = (GameFeatureChoiceGroups { }).jinit_GameFeatureChoiceGroups_0();
   
   GameFeatureChoiceGroups_gameFeatureChoiceGroupsMultiple = (GameFeatureChoiceGroups { }).jinit_GameFeatureChoiceGroups_0();
}

GameFeatureChoiceGroups GameFeatureChoiceGroups_getExclusiveInstance()
{
        return (GameFeatureChoiceGroups_jclinit(), GameFeatureChoiceGroups_gameFeatureChoiceGroupsExclusive);
}

GameFeatureChoiceGroups GameFeatureChoiceGroups_getMultipleInstance()
{
        return (GameFeatureChoiceGroups_jclinit(), GameFeatureChoiceGroups_gameFeatureChoiceGroupsMultiple);
}


