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
// package org.allbinary.graphics.j2me.workarea.properties
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "JPanel"
import "JButton"
import "JTextField"
import "GridLayout"
import "Font"

public class PropertiesJPanel : JPanel
{
public:
   JButton rotateJButton;
   JButton copyVerticalJButton;
   JButton leftJButton;
   JPanel rotateJPanel;
   JTextField angleJTextField;
   JPanel workAreaPropertiesJPanel;
   JPanel modifierJPanel;
   JButton upJButton;
   JPanel jPanel8;
   JButton downJButton;
   JPanel jPanel7;
   JButton rightJButton;
   JButton copyHorizontalJButton;
   PropertiesJPanel jinit_PropertiesJPanel_0()
   {
      jinit_JPanel_0();
      {
        this.initComponents();
      }
      return this;
   }
   virtual void set_(JPanel panel)
   {
        this.workAreaPropertiesJPanel.add(panel);
        this.repaint();
   }
   void initComponents()
   {
        this.workAreaPropertiesJPanel = (JPanel { }).jinit_JPanel_0();
        this.modifierJPanel = (JPanel { }).jinit_JPanel_0();
        this.copyVerticalJButton = (JButton { }).jinit_JButton_0();
        this.copyHorizontalJButton = (JButton { }).jinit_JButton_0();
        this.rotateJPanel = (JPanel { }).jinit_JPanel_0();
        this.rotateJButton = (JButton { }).jinit_JButton_0();
        this.angleJTextField = (JTextField { }).jinit_JTextField_0();
        this.jPanel7 = (JPanel { }).jinit_JPanel_0();
        this.upJButton = (JButton { }).jinit_JButton_0();
        this.downJButton = (JButton { }).jinit_JButton_0();
        this.jPanel8 = (JPanel { }).jinit_JPanel_0();
        this.leftJButton = (JButton { }).jinit_JButton_0();
        this.rightJButton = (JButton { }).jinit_JButton_0();
        this.setLayout((GridLayout { }).jinit_GridLayout_2(2, 1));
        this.workAreaPropertiesJPanel.setLayout((GridLayout { }).jinit_GridLayout_0());
        this.add(this.workAreaPropertiesJPanel);
        this.modifierJPanel.setLayout((GridLayout { }).jinit_GridLayout_2(6, 0));
        this.copyVerticalJButton.setFont((Font { }).jinit_Font_3(JR_lit("Dialog"), 0, 10));
        this.copyVerticalJButton.setText(JR_lit("Copy Vertical"));
        this.modifierJPanel.add(this.copyVerticalJButton);
        this.copyHorizontalJButton.setFont((Font { }).jinit_Font_3(JR_lit("Dialog"), 0, 10));
        this.copyHorizontalJButton.setText(JR_lit("Copy Horizontal"));
        this.modifierJPanel.add(this.copyHorizontalJButton);
        this.rotateJPanel.setLayout((GridLayout { }).jinit_GridLayout_2(1, 2));
        this.rotateJButton.setFont((Font { }).jinit_Font_3(JR_lit("Dialog"), 0, 10));
        this.rotateJButton.setText(JR_lit("Rotate"));
        this.rotateJPanel.add(this.rotateJButton);
        this.angleJTextField.setText(JR_lit("Angle"));
        this.rotateJPanel.add(this.angleJTextField);
        this.modifierJPanel.add(this.rotateJPanel);
        this.jPanel7.setLayout((GridLayout { }).jinit_GridLayout_2(1, 2));
        this.upJButton.setFont((Font { }).jinit_Font_3(JR_lit("Dialog"), 0, 10));
        this.upJButton.setText(JR_lit("Up"));
        this.jPanel7.add(this.upJButton);
        this.downJButton.setFont((Font { }).jinit_Font_3(JR_lit("Dialog"), 0, 10));
        this.downJButton.setText(JR_lit("Down"));
        this.jPanel7.add(this.downJButton);
        this.modifierJPanel.add(this.jPanel7);
        this.jPanel8.setLayout((GridLayout { }).jinit_GridLayout_2(1, 2));
        this.leftJButton.setFont((Font { }).jinit_Font_3(JR_lit("Dialog"), 0, 10));
        this.leftJButton.setText(JR_lit("Left"));
        this.jPanel8.add(this.leftJButton);
        this.rightJButton.setFont((Font { }).jinit_Font_3(JR_lit("Dialog"), 0, 10));
        this.rightJButton.setText(JR_lit("Right"));
        this.jPanel8.add(this.rightJButton);
        this.modifierJPanel.add(this.jPanel8);
        this.add(this.modifierJPanel);
   }
};


void PropertiesJPanel_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


