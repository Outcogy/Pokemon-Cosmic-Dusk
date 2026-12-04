class PBTrainers
TRAINER_MALE=0
TRAINER_GIRL=1
TRAINER_NB=2

def self.getName(id)
return pbGetMessage(MessageTypes::TrainerTypes,id)
end
def self.getCount
return 3
end
def self.maxValue
return 2
end
end