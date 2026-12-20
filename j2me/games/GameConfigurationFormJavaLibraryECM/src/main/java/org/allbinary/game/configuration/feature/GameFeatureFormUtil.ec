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
import "LogUtil"
import "MIDPUtil"
import "StringMaker"
import "ChoiceGroup"
import "StringUtil"
import "NullImage"
import "BasicArrayList"
import "Features"
import "Feature"
import "ABHashtable"
import "HashtableUtil"
import "CommandForm"
import "LcduiItem"
import "GameConfigurationGauge"
import "GameFeatureUtil"
import "GameConfigurationUtil"

public class GameFeatureFormUtil : JObject
{
public:
   LogUtil logUtil;
   MIDPUtil meUtil;

   void jfields_GameFeatureFormUtil()
   {
    this.logUtil = LogUtil_getInstance();
    this.meUtil = MIDPUtil_getInstance();
   }

   GameFeatureFormUtil jinit_GameFeatureFormUtil_0()
   {
      jinit_JObject_0();
      jfields_GameFeatureFormUtil();
      return this;
   }
   virtual ChoiceGroup getChoiceGroup(ABHashtable hashtable, JString name, int option)
   {
      StringUtil jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
        StringMaker stringMaker;
        ChoiceGroup choiceGroup;
        BasicArrayList list;
        Features features;
        JString ADD_CHOICE;
        JString GET_CHOICE_GROUP;
        int size;
        stringMaker = (StringMaker { }).jinit_StringMaker_0();
        jtemp1 = StringUtil_getInstance();
        choiceGroup = (ChoiceGroup { }).jinit_ChoiceGroup_4(name, option, (void *)(jtemp1.getArrayInstance()), (void *)((NullImage_jclinit(), NullImage_NULL_IMAGE_ARRAY)));
        list = ((BasicArrayList)(hashtable.get_(((JObject)(name)))));
        features = Features_getInstance();
        ADD_CHOICE = JR_lit(": Adding Choice: ");
        GET_CHOICE_GROUP = JR_lit("getChoiceGroup");
        size = list.size();
        { int index; for (index = 0; index < size; index++) {
            Feature gameFeature;
            gameFeature = ((Feature)(list.objectArray[JR_index((void *)(list.objectArray), index)]));
            stringMaker.delete_(0, stringMaker.length());
            jtemp4 = stringMaker.append(name);
            jtemp3 = jtemp4.append(ADD_CHOICE);
            jtemp2 = jtemp3.append(gameFeature.toString());
            this.logUtil.putF(jtemp2.toString(), this, GET_CHOICE_GROUP);
            choiceGroup.append_2_StringImage(gameFeature.toString(), (NullImage_jclinit(), NullImage_NULL_IMAGE));
            if (features.isFeature(gameFeature)) {
                choiceGroup.setSelectedIndex_2_intboolean(index, true);
            }
        } }
        return choiceGroup;
   }
   virtual void addChoiceGroup(CommandForm form, ABHashtable hashtable, int option)
   {
      HashtableUtil jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp7;
        StringMaker stringMaker;
        JString ADDING_CHOICE_GROUP;
        JString ADD_CHOICE_GROUP;
        int size;
        JObject * objectArray;
        JString name;
        stringMaker = (StringMaker { }).jinit_StringMaker_0();
        ADDING_CHOICE_GROUP = JR_lit("Adding Choice Group: ");
        ADD_CHOICE_GROUP = JR_lit("addChoiceGroup");
        size = hashtable.size();
        jtemp5 = HashtableUtil_getInstance();
        objectArray = (void *)(jtemp5.getKeysAsArray(hashtable));
        name = null;
        { int index; for (index = 0; index < size; index++) {
            name = ((JString)(objectArray[JR_index((void *)(objectArray), index)]));
            stringMaker.delete_(0, stringMaker.length());
            jtemp7 = stringMaker.append(ADDING_CHOICE_GROUP);
            jtemp6 = jtemp7.append(name);
            this.logUtil.putF(jtemp6.toString(), this, ADD_CHOICE_GROUP);
            this.meUtil.appendItem(form, this.getChoiceGroup(hashtable, name, option));
        } }
   }
   virtual void setDefault(CommandForm form)
   {
      GameFeatureUtil jtemp8;
      GameConfigurationUtil jtemp9;
        int size;
        size = form.size_0();
        { int index; for (index = 0; index < size; index++) {
            LcduiItem item;
            item = form.get__1_int(index);
            if (JR_isA(item, class(GameConfigurationGauge))) {
                jtemp9 = GameConfigurationUtil_getInstance();
                jtemp9.setDefault(((GameConfigurationGauge)(item)));
            } else if (JR_isA(item, class(ChoiceGroup))) {
                jtemp8 = GameFeatureUtil_getInstance();
                jtemp8.setDefault(((ChoiceGroup)(item)));
            }
        } }
   }
};

GameFeatureFormUtil GameFeatureFormUtil_instance;

void GameFeatureFormUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GameFeatureFormUtil_instance = (GameFeatureFormUtil { }).jinit_GameFeatureFormUtil_0();
}

GameFeatureFormUtil GameFeatureFormUtil_getInstance()
{
        return (GameFeatureFormUtil_jclinit(), GameFeatureFormUtil_instance);
}


