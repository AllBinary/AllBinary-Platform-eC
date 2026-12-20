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
// package org.allbinary.game.configuration
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CommandForm"
import "MIDPUtil"
import "GameFeatureFormUtil"
import "GameFeatureChoiceGroups"
import "Choice"
import "GameFeatureItemStateListener"
import "CommandListener"
import "BasicColor"
import "AbeClientInformationInterface"
import "OrientationData"
import "ABHashtable"
import "BasicArrayList"
import "SensorFeatureFactory"
import "GameConfigurationTextInput"
import "HashtableUtil"
import "TextField"
import "GameConfigurationSingleton"
import "MyCommandsFactory"
import "Command"
import "StringMaker"
import "GameConfiguration"
import "GameConfigurationGauge"
import "GameFeatureItemCommandListener"
import "GameCommandsFactory"
import "LcduiItem"
import "GameConfigurationUtil"
import "StdUtil"
import "GameConfigurationCentral"
import "SCALE"
import "GameConfigurationPersistanceSingleton"
import "KeyValuePersistance"

public class GameOptionsForm : CommandForm
{
public:
   MIDPUtil meUtil;

   void jfields_GameOptionsForm()
   {
    this.meUtil = MIDPUtil_getInstance();
   }
   GameOptionsForm jinit_GameOptionsForm_4(JObject commandListener, JString title, BasicColor backgrounBasicColor, BasicColor foregroundBasicColor)
   {
      GameFeatureChoiceGroups jtemp1;
      GameFeatureChoiceGroups jtemp2;
      {
        GameFeatureFormUtil gameFeatureFormUtil;
        jinit_CommandForm_4(commandListener, title, backgrounBasicColor, foregroundBasicColor);
        jfields_GameOptionsForm();
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.addConfiguration();
        gameFeatureFormUtil = GameFeatureFormUtil_getInstance();
        jtemp1 = GameFeatureChoiceGroups_getExclusiveInstance();
        gameFeatureFormUtil.addChoiceGroup(this, jtemp1.get_(), (Choice_jclinit(), Choice_EXCLUSIVE));
        jtemp2 = GameFeatureChoiceGroups_getMultipleInstance();
        gameFeatureFormUtil.addChoiceGroup(this, jtemp2.get_(), (Choice_jclinit(), Choice_MULTIPLE));
        this.initCommands(commandListener);
        this.setItemStateListener_1_ItemStateListener((GameFeatureItemStateListener { }).jinit_GameFeatureItemStateListener_1(this));
        this.addTextFieldsIfSimulated();
      }
      return this;
   }
   virtual void closeClientInformation(JObject abeClientInformation)
   {
        CommandForm::close();
        this.save(abeClientInformation);
   }
   void addTextFieldsIfSimulated()
   {
      OrientationData jtemp3;
      GameFeatureChoiceGroups jtemp4;
      SensorFeatureFactory jtemp5;
        JString key;
        ABHashtable hashtable;
        jtemp3 = OrientationData_getInstance();
        key = jtemp3.ORIENTATION_SENSOR_INPUT;
        jtemp4 = GameFeatureChoiceGroups_getExclusiveInstance();
        hashtable = jtemp4.get_();
        if (hashtable != null) {
            JObject listCanBeNull;
            listCanBeNull = hashtable.get_(key);
            if (listCanBeNull != null) {
                BasicArrayList list;
                list = ((BasicArrayList)(listCanBeNull));
                jtemp5 = SensorFeatureFactory_getInstance();
                if (list.contains(jtemp5.SIMULATED_ORIENTATION_SENSORS)) {
                    this.addTextFields();
                }
            }
        }
   }
   void addTextFields()
   {
      HashtableUtil jtemp6;
        ABHashtable hashtable;
        int size;
        JObject * objectArray;
        GameConfigurationTextInput gameConfigurationTextInput;
        TextField textField;
        hashtable = GameConfigurationTextInput_getHashtable();
        size = hashtable.size();
        jtemp6 = HashtableUtil_getInstance();
        objectArray = (void *)(jtemp6.getKeysAsArray(hashtable));
        gameConfigurationTextInput = null;
        textField = null;
        { int index; for (index = 0; index < size; index++) {
            gameConfigurationTextInput = ((GameConfigurationTextInput)(hashtable.get_(((JObject)(objectArray[JR_index((void *)(objectArray), index)])))));
            textField = (TextField { }).jinit_TextField_4(gameConfigurationTextInput.getLabel(), gameConfigurationTextInput.getText(), 30, (TextField_jclinit(), TextField_ANY));
            this.meUtil.appendItem(this, textField);
        } }
   }
   void addConfiguration()
   {
      GameConfigurationSingleton jtemp7;
      MyCommandsFactory jtemp8;
      StringMaker jtemp9;
      StringMaker jtemp10;
        JString METHOD_NAME;
        JString NAME;
        BasicArrayList list;
        Command GAUGE_CHANGE;
        StringMaker stringMaker;
        int size;
        GameConfiguration gameConfiguration;
        GameConfigurationGauge gauge;
        METHOD_NAME = JR_lit("addConfiguration");
        NAME = JR_lit("Name: ");
        jtemp7 = GameConfigurationSingleton_getInstance();
        list = jtemp7.getOptionsBasicArrayList();
        jtemp8 = MyCommandsFactory_getInstance();
        GAUGE_CHANGE = jtemp8.GAUGE_CHANGE;
        stringMaker = (StringMaker { }).jinit_StringMaker_0();
        size = list.size();
        gameConfiguration = null;
        gauge = null;
        { int index; for (index = 0; index < size; index++) {
            gameConfiguration = ((GameConfiguration)(list.objectArray[JR_index((void *)(list.objectArray), index)]));
            stringMaker.delete_(0, stringMaker.length());
            jtemp10 = stringMaker.append(NAME);
            jtemp9 = jtemp10.append(gameConfiguration.toString());
            this.logUtil.putF(jtemp9.toString(), this, METHOD_NAME);
            gauge = (GameConfigurationGauge { }).jinit_GameConfigurationGauge_1(gameConfiguration);
            gauge.setDefaultCommand_1_Command(GAUGE_CHANGE);
            gauge.setItemCommandListener_1_ItemCommandListener((GameFeatureItemCommandListener { }).jinit_GameFeatureItemCommandListener_1(this));
            this.meUtil.appendItem(this, gauge);
        } }
   }
   virtual void initCommands(JObject cmdListener)
   {
        GameCommandsFactory gameCommandsFactory;
        gameCommandsFactory = GameCommandsFactory_getInstance();
        this.removeAllCommands();
        this.addCommand_1_Command(gameCommandsFactory.CLOSE_OPTIONS);
        this.addCommand_1_Command(gameCommandsFactory.DEFAULT_OPTIONS);
        this.setCommandListener_1_CommandListener(cmdListener);
   }
   virtual void save(JObject abeClientInformation)
   {
      GameConfigurationUtil jtemp11;
      GameConfigurationUtil jtemp12;
      StdUtil jtemp13;
      GameConfigurationCentral jtemp14;
      Integer jtemp15;
        int size;
        LcduiItem item;
        ABHashtable hashtable;
        GameConfiguration SCALE;
        KeyValuePersistance keyValuePersistance;
        BasicArrayList list;
        int size2;
        Integer integer;
        size = this.size_0();
        item = null;
        { int index; for (index = 0; index < size; index++) {
            item = this.get__1_int(index);
            if (JR_isA(item, class(GameConfigurationGauge))) {
                jtemp11 = GameConfigurationUtil_getInstance();
                jtemp11.update(((GameConfigurationGauge)(item)));
            } else if (JR_isA(item, class(TextField))) {
                GameConfigurationTextInput_update(((TextField)(item)));
            }
        } }
        jtemp12 = GameConfigurationUtil_getInstance();
        jtemp12.updateCompetitionValue();
        jtemp13 = StdUtil_getInstance();
        hashtable = jtemp13.createHashtable();
        jtemp14 = GameConfigurationCentral_getInstance();
        SCALE = jtemp14.SCALE;
        jtemp15 = SCALE.getValue();
        hashtable.put(SCALE.getName(), JR_ofInt(jtemp15.intValue()));
        keyValuePersistance = GameConfigurationPersistanceSingleton_getInstance();
        keyValuePersistance.clear();
        keyValuePersistance.loadAll(abeClientInformation);
        list = keyValuePersistance.getIds();
        keyValuePersistance.save(abeClientInformation, hashtable);
        size2 = list.size();
        integer = null;
        { int index; for (index = 0; index < size2; index++) {
            integer = ((Integer)(list.objectArray[JR_index((void *)(list.objectArray), index)]));
            keyValuePersistance.delete_(abeClientInformation, integer.intValue());
        } }
   }
};


void GameOptionsForm_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


