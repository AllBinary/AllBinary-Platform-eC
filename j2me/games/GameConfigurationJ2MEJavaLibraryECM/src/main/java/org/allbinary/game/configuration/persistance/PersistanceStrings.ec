/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.game.configuration.persistance
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class PersistanceStrings : JObject
{
public:
   JString SAVING;
   JString NUMBER_OF_RECORDS;
   JString LOADING_ID;
   JString LOAD_ALL;
   JString DELETING_WITH_ID;
   JString CLOSING_RECORDSTORE;
   JString NOT_SAVING;
   JString ERROR_LOADING;
   JString ERROR_LOADING_ID;
   JString ID;
   JString GAME_ACTION_INPUT;

   void jfields_PersistanceStrings()
   {
    this.SAVING = JR_lit("Saving: ");
    this.NUMBER_OF_RECORDS = JR_lit("Number of records: ");
    this.LOADING_ID = JR_lit("Loading data with id: ");
    this.LOAD_ALL = JR_lit("loadAll");
    this.DELETING_WITH_ID = JR_lit("Deleting data with id: ");
    this.CLOSING_RECORDSTORE = JR_lit("Closing RecordStore");
    this.NOT_SAVING = JR_lit("Not Saving: ");
    this.ERROR_LOADING = JR_lit("Error Loading gameActionInput: ");
    this.ERROR_LOADING_ID = JR_lit("Error Loading id: ");
    this.ID = JR_lit(" id: ");
    this.GAME_ACTION_INPUT = JR_lit(" GameActionInput: ");
   }

   PersistanceStrings jinit_PersistanceStrings_0()
   {
      jinit_JObject_0();
      jfields_PersistanceStrings();
      return this;
   }
};

PersistanceStrings PersistanceStrings_instance;

void PersistanceStrings_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PersistanceStrings_instance = (PersistanceStrings { }).jinit_PersistanceStrings_0();
}

PersistanceStrings PersistanceStrings_getInstance()
{
        return (PersistanceStrings_jclinit(), PersistanceStrings_instance);
}


