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
// package org.allbinary.input.automation.actions.script.condition.processors.input
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "JPanel"
import "JComboBox"
import "JLabel"
import "DefaultComboBoxModel"
import "GroupLayout"
import "LayoutStyle"

public class InputAutomationTypeJPanel : JPanel
{
public:
   JComboBox inputAutomationTypeJComboBox;
   JLabel jLabel1;
   InputAutomationTypeJPanel jinit_InputAutomationTypeJPanel_0()
   {
      jinit_JPanel_0();
      {
        this.initComponents();
      }
      return this;
   }
   virtual JComboBox getInputAutomationTypeJComboBox()
   {
        return this.inputAutomationTypeJComboBox;
   }
   virtual void setInputAutomationTypeJComboBox(JComboBox inputAutomationTypeJComboBox)
   {
        this.inputAutomationTypeJComboBox = inputAutomationTypeJComboBox;
   }
   void initComponents()
   {
        GroupLayout layout;
        this.inputAutomationTypeJComboBox = (JComboBox { }).jinit_JComboBox_0();
        this.jLabel1 = (JLabel { }).jinit_JLabel_0();
        this.inputAutomationTypeJComboBox.setModel((DefaultComboBoxModel { }).jinit_DefaultComboBoxModel_1(((JString *) JR_arrayOfRef(4, JR_lit("DirectX"), JR_lit("DirectX 8"), JR_lit("Low Level"), JR_lit("Java Robot")))));
        this.jLabel1.setText(JR_lit("Input Type:"));
        layout = (GroupLayout { }).jinit_GroupLayout_1(this);
        this.setLayout(layout);
        
        
        
        
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(this.jLabel1).addPreferredGap(LayoutStyle_ComponentPlacement.RELATED).addComponent(this.inputAutomationTypeJComboBox, 0, 98, (Short_jclinit(), Short_MAX_VALUE))));
        
        
        
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout_Alignment.LEADING).addGroup(layout.createParallelGroup(GroupLayout_Alignment.BASELINE).addComponent(this.jLabel1).addComponent(this.inputAutomationTypeJComboBox, GroupLayout_PREFERRED_SIZE, GroupLayout_DEFAULT_SIZE, GroupLayout_PREFERRED_SIZE)));
   }
};


void InputAutomationTypeJPanel_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


