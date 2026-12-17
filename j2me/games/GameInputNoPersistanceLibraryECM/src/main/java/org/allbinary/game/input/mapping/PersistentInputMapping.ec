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
// package org.allbinary.game.input.mapping
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "NullUtil"
import "GamePersistanceStrings"
import "LogUtil"
import "CommonStrings"
import "EnumerationUtil"
import "InputToGameKeyMapping"
import "NullInputMappingEventListener"
import "InputMappingEventListenerInterface"
import "InputPersistance"
import "AbeClientInformationInterface"
import "InputMappingEvent"
import "PreLogUtil"
import "BasicArrayList"
import "ABHashtable"
import "Enumeration"
import "Input"
import "StringMaker"

//GameInputNoPersistanceLibrary
public class PersistentInputMapping : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   EnumerationUtil enumerationUtil;
   InputToGameKeyMapping inputMapping;
   JObject inputMappingEventListenerInterface;
   InputPersistance inputPersistance;
   InputMappingEvent inputMappingEvent;

   void jfields_PersistentInputMapping()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.enumerationUtil = EnumerationUtil_getInstance();
    this.inputMapping = (InputToGameKeyMapping { }).jinit_InputToGameKeyMapping_0();
    this.inputMappingEventListenerInterface = (NullInputMappingEventListener_jclinit(), NullInputMappingEventListener_NULL_INPUT_MAPPING_EVENT_LISTENER);
    this.inputMappingEvent = (InputMappingEvent { }).jinit_InputMappingEvent_1(this);
   }
   PersistentInputMapping jinit_PersistentInputMapping_1(JString name)
   {
      jinit_JObject_0();
      jfields_PersistentInputMapping();
      {
        this.inputPersistance = (InputPersistance { }).jinit_InputPersistance_1(name);
      }
      return this;
   }
   virtual int getTotalMapped()
   {
      ABHashtable jtemp4;
      InputToGameKeyMapping jtemp5;
        jtemp5 = this.getInputMapping();
        jtemp4 = jtemp5.getHashtable();
        return jtemp4.size();
   }
   virtual bool isDefaultNew()
   {
        return false;
   }
   virtual InputToGameKeyMapping getDefault()
   {
        return InputToGameKeyMapping_getNullInstance();
   }
   virtual void setDefault(JObject abeClientInformation)
   {
      InputToGameKeyMapping jtemp6;
      InputToGameKeyMapping jtemp7;
        jtemp6 = this.getInputMapping();
        jtemp6.removeAll();
        jtemp7 = this.getInputMapping();
        jtemp7.addMapping(this.getDefault());
        this.save(abeClientInformation);
   }
   virtual void update(JObject abeClientInformation)
   {
        this.inputPersistance.deleteAll(abeClientInformation);
        this.save(abeClientInformation);
   }
   virtual void save(JObject abeClientInformation)
   {
      InputToGameKeyMapping jtemp8;
      JObject jtemp9;
        jtemp8 = this.getInputMapping();
        this.inputPersistance.save(abeClientInformation, jtemp8.getHashtable());
        this.inputMappingEvent.setInputToGameKeyMapping(this.getInputMapping());
        if (this.getInputMappingEventListenerInterface() != null) {
            jtemp9 = this.getInputMappingEventListenerInterface();
            ((void (*)(void *, void *))JR_method(jtemp9, "onInputMappingEvent"))(jtemp9, this.inputMappingEvent);
        }
   }
   virtual void init(JObject abeClientInformation)
   {
      InputToGameKeyMapping jtemp10;
        BasicArrayList list;
        int totalMappedTo;
        int size;
        ABHashtable hashtable;
        JObject enumeration;
        Input mappedToInput;
        Input gameActionInput;
        StringMaker stringBuffer;
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.INIT);
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.inputPersistance.loadAll(abeClientInformation);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            PreLogUtil_putOE(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e);
            this.inputPersistance.deleteRecoreStore(abeClientInformation);
            this.setDefault(abeClientInformation);
            this.inputPersistance.loadAll(abeClientInformation);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
        list = this.inputPersistance.getList();
        totalMappedTo = 0;
        size = list.size();
        hashtable = null;
        enumeration = null;
        mappedToInput = null;
        gameActionInput = null;
        { int index; for (index = 0; index < size; index++) {
            hashtable = ((ABHashtable)(list.objectArray[JR_index((void *)(list.objectArray), index)]));
            enumeration = hashtable.keys();
            while (this.enumerationUtil.hasMoreElements(enumeration)) {
                mappedToInput = ((Input)(this.enumerationUtil.nextElement(enumeration)));
                gameActionInput = ((Input)(hashtable.get_(mappedToInput)));
                totalMappedTo++;
                jtemp10 = this.getInputMapping();
                jtemp10.add(gameActionInput, mappedToInput);
            }
        } }
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("End - Total Loaded Keys Mapped: "));
        stringBuffer.appendint(this.getTotalMapped());
        stringBuffer.append(JR_lit(" to: "));
        stringBuffer.appendint(totalMappedTo);
        this.logUtil.putF(stringBuffer.toString(), this, this.commonStrings.INIT);
   }
   virtual void setInputMappingEventListenerInterface(JObject inputMappingEventListenerInterface)
   {
        this.inputMappingEventListenerInterface = inputMappingEventListenerInterface;
   }
   JObject getInputMappingEventListenerInterface()
   {
        return this.inputMappingEventListenerInterface;
   }
   virtual InputToGameKeyMapping getInputMapping()
   {
        return this.inputMapping;
   }
   virtual bool isDelete(Input input)
   {
        JR_throw((Exception { }).jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED));
   }
   virtual bool isSystemInput(Input input)
   {
        JR_throw((Exception { }).jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED));
   }
};

JObject PersistentInputMapping_instance;

void PersistentInputMapping_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   PersistentInputMapping_instance = jtemp1.NULL_OBJECT;
}

PersistentInputMapping PersistentInputMapping_getNullInstance()
{
      NullUtil jtemp2;
      GamePersistanceStrings jtemp3;
        jtemp2 = NullUtil_getInstance();
        if ((PersistentInputMapping_jclinit(), PersistentInputMapping_instance) == jtemp2.NULL_OBJECT) {
            jtemp3 = GamePersistanceStrings_getInstance();
            PersistentInputMapping_instance = (PersistentInputMapping { }).jinit_PersistentInputMapping_1(jtemp3.SAVED_INPUT_CONFIGURATION_RECORD_ID);
        }
        return ((PersistentInputMapping)((PersistentInputMapping_jclinit(), PersistentInputMapping_instance)));
}


