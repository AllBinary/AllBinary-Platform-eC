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
import "TsUtil"
import "EnumerationUtil"
import "StringMaker"
import "Features"
import "Feature"
import "ChoiceGroup"
import "GameFeatureChoiceGroups"
import "Enumeration"
import "CommonLabels"
import "ABHashtable"
import "HashtableUtil"
import "BasicArrayList"

public class GameFeatureUtil : JObject
{
public:
   LogUtil logUtil;
   TsUtil tsUtil;
   EnumerationUtil enumerationUtil;
   JString ON_GAME_FEATURE_CHANGE;
   JString GAME_FEATURE_CHANGED;

   void jfields_GameFeatureUtil()
   {
    this.logUtil = LogUtil_getInstance();
    this.tsUtil = TsUtil_getInstance();
    this.enumerationUtil = EnumerationUtil_getInstance();
    this.ON_GAME_FEATURE_CHANGE = JR_lit("onGameFeatureChange");
    this.GAME_FEATURE_CHANGED = JR_lit("Game Feature Changed: ");
   }

   GameFeatureUtil jinit_GameFeatureUtil_0()
   {
      jinit_JObject_0();
      jfields_GameFeatureUtil();
      return this;
   }
   virtual void setDefault(ChoiceGroup choiceGroup)
   {
        StringMaker stringBuffer;
        JString METHOD_NAME;
        JString SELECTED_ARRAY_RETURN;
        JString SELECTED_SEP;
        bool * selectedArray_return;
        int total;
        Features features;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        METHOD_NAME = JR_lit("setDefault");
        SELECTED_ARRAY_RETURN = JR_lit("selectedArray_return[");
        SELECTED_SEP = JR_lit("] = ");
        selectedArray_return = ((bool *) JR_newArray(sizeof(bool), choiceGroup.size_0()));
        total = choiceGroup.getSelectedFlags_1_booleanA((void *)(selectedArray_return));
        stringBuffer.append(JR_lit("Multiple Total Choices: "));
        stringBuffer.appendint(total);
        this.logUtil.putF(stringBuffer.toString(), this, METHOD_NAME);
        features = Features_getInstance();
        { int index; for (index = 0; index < JR_len(selectedArray_return); index++) {
            bool isSelected;
            JString selectedChoiceLabel;
            Feature gameFeature;
            isSelected = selectedArray_return[JR_index((void *)(selectedArray_return), index)];
            stringBuffer.delete_(0, stringBuffer.length());
            stringBuffer.append(SELECTED_ARRAY_RETURN);
            stringBuffer.appendint(index);
            stringBuffer.append(SELECTED_SEP);
            stringBuffer.appendboolean(isSelected);
            this.logUtil.putF(stringBuffer.toString(), this, METHOD_NAME);
            selectedChoiceLabel = choiceGroup.getString_1_int(index);
            gameFeature = Feature_getInstance1(selectedChoiceLabel);
            if (features.isDefault(gameFeature)) {
                features.add(gameFeature);
                choiceGroup.setSelectedIndex_2_intboolean(index, true);
            } else {
                features.remove(gameFeature);
                choiceGroup.setSelectedIndex_2_intboolean(index, false);
            }
        } }
   }
   virtual void updateMultiple(ChoiceGroup choiceGroup)
   {
        StringMaker stringBuffer;
        JString METHOD_NAME;
        JString SELECTED_ARRAY_RETURN;
        JString SELECTED_SEP;
        bool * selectedArray_return;
        int total;
        Features features;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        METHOD_NAME = JR_lit("updateMultiple");
        SELECTED_ARRAY_RETURN = JR_lit("selectedArray_return[");
        SELECTED_SEP = JR_lit("] = ");
        selectedArray_return = ((bool *) JR_newArray(sizeof(bool), choiceGroup.size_0()));
        total = choiceGroup.getSelectedFlags_1_booleanA((void *)(selectedArray_return));
        stringBuffer.append(JR_lit("Multiple Total Choices: "));
        stringBuffer.appendint(total);
        this.logUtil.putF(stringBuffer.toString(), this, METHOD_NAME);
        features = Features_getInstance();
        { int index; for (index = 0; index < JR_len(selectedArray_return); index++) {
            bool isSelected;
            JString selectedChoiceLabel;
            Feature gameFeature;
            isSelected = selectedArray_return[JR_index((void *)(selectedArray_return), index)];
            stringBuffer.delete_(0, stringBuffer.length());
            stringBuffer.append(SELECTED_ARRAY_RETURN);
            stringBuffer.appendint(index);
            stringBuffer.append(SELECTED_SEP);
            stringBuffer.appendboolean(isSelected);
            this.logUtil.putF(stringBuffer.toString(), this, METHOD_NAME);
            selectedChoiceLabel = choiceGroup.getString_1_int(index);
            gameFeature = Feature_getInstance1(selectedChoiceLabel);
            if (!isSelected && features.isFeature(gameFeature)) {
                features.remove(gameFeature);
            } else if (isSelected && !features.isFeature(gameFeature)) {
                features.add(gameFeature);
            }
        } }
   }
   virtual void updateExclusiveForChoiceGroup(ChoiceGroup choiceGroup)
   {
        StringMaker stringBuffer;
        JString METHOD_NAME;
        JString SELECTED_ARRAY_RETURN;
        JString SELECTED_SEP;
        bool * selectedArray_return;
        int total;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        METHOD_NAME = JR_lit("updateExclusive");
        SELECTED_ARRAY_RETURN = JR_lit("selectedArray_return[");
        SELECTED_SEP = JR_lit("] = ");
        selectedArray_return = ((bool *) JR_newArray(sizeof(bool), choiceGroup.size_0()));
        total = choiceGroup.getSelectedFlags_1_booleanA((void *)(selectedArray_return));
        stringBuffer.append(JR_lit("Exclusive Total Choices: 1=="));
        stringBuffer.appendint(total);
        this.logUtil.putF(stringBuffer.toString(), this, METHOD_NAME);
        { int index; for (index = 0; index < JR_len(selectedArray_return); index++) {
            bool isSelected;
            isSelected = selectedArray_return[JR_index((void *)(selectedArray_return), index)];
            stringBuffer.delete_(0, stringBuffer.length());
            stringBuffer.append(SELECTED_ARRAY_RETURN);
            stringBuffer.appendint(index);
            stringBuffer.append(SELECTED_SEP);
            stringBuffer.appendboolean(isSelected);
            this.logUtil.putF(stringBuffer.toString(), this, METHOD_NAME);
            if (isSelected) {
                JString selectedChoiceLabel;
                selectedChoiceLabel = choiceGroup.getString_1_int(index);
                this.updateExclusive(selectedChoiceLabel);
            }
        } }
   }
   virtual bool isExclusive(JString itemLabel)
   {
      ABHashtable jtemp1;
      GameFeatureChoiceGroups jtemp2;
        JObject enumeration;
        JString name;
        jtemp2 = GameFeatureChoiceGroups_getExclusiveInstance();
        jtemp1 = jtemp2.get_();
        enumeration = jtemp1.keys();
        name = null;
        while (this.enumerationUtil.hasMoreElements(enumeration)) {
            name = ((JString)(this.enumerationUtil.nextElement(enumeration)));
            if (this.tsUtil.compareTo(itemLabel, name) == 0) {
                return true;
            }
        }
        return false;
   }
   void updateExclusive(JString selectedChoiceLabel)
   {
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      CommonLabels jtemp6;
      GameFeatureChoiceGroups jtemp7;
      HashtableUtil jtemp8;
        Feature gameFeature;
        ABHashtable hashtable;
        JObject * objectArray;
        BasicArrayList basicArrayList;
        JObject anyType;
        int size;
        jtemp6 = CommonLabels_getInstance();
        jtemp5 = (StringMaker { }).jinit_StringMaker_0();
        jtemp4 = jtemp5.append(jtemp6.ITEM_LABEL);
        jtemp3 = jtemp4.append(selectedChoiceLabel);
        this.logUtil.putF(jtemp3.toString(), this, JR_lit("updateExclusive"));
        gameFeature = Feature_getInstance1(selectedChoiceLabel);
        jtemp7 = GameFeatureChoiceGroups_getExclusiveInstance();
        hashtable = jtemp7.get_();
        jtemp8 = HashtableUtil_getInstance();
        objectArray = (void *)(jtemp8.getKeysAsArray(hashtable));
        basicArrayList = null;
        anyType = null;
        size = JR_len(objectArray);
        { int index; for (index = 0; index < size; index++) {
            anyType = ((JObject)(objectArray[JR_index((void *)(objectArray), index)]));
            basicArrayList = ((BasicArrayList)(hashtable.get_(anyType)));
            this.updateExclusiveList(gameFeature, basicArrayList);
        } }
   }
   virtual void updateExclusiveList(Feature gameFeature, BasicArrayList list)
   {
        if (list.contains(gameFeature)) {
            Features features;
            int addIndex;
            int size;
            features = Features_getInstance();
            addIndex = list.indexOf(gameFeature);
            size = list.size();
            { int index; for (index = 0; index < size; index++) {
                if (addIndex != index) {
                    features.remove(((Feature)(list.objectArray[JR_index((void *)(list.objectArray), index)])));
                } else {
                    features.add(((Feature)(list.objectArray[JR_index((void *)(list.objectArray), index)])));
                }
            } }
        }
   }
};

GameFeatureUtil GameFeatureUtil_instance;

void GameFeatureUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GameFeatureUtil_instance = (GameFeatureUtil { }).jinit_GameFeatureUtil_0();
}

GameFeatureUtil GameFeatureUtil_getInstance()
{
        return (GameFeatureUtil_jclinit(), GameFeatureUtil_instance);
}


