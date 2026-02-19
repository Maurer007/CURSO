import { HttpException, HttpStatus, Injectable } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { In, Repository } from 'typeorm';
import { User } from '../users/user.entity';
import { RegisterAuthDto } from './dto/register-auth.dto';
import { LoginAuthDto } from './dto/login-auth.dto';
import { compare } from 'bcrypt';
import { JwtService } from '@nestjs/jwt';
import { Rol } from 'src/roles/rol.entity';


@Injectable()
export class AuthService {

    constructor(
        @InjectRepository(User) private usersRepository: Repository<User>,
        @InjectRepository(Rol) private rolesRepository: Repository<Rol>,

        private jwtService: JwtService
    ) { }

    async register(user:RegisterAuthDto){

        const {email, phone} = user;
        const emailExist = await this.usersRepository.findOneBy({email: email})
        if (emailExist){
            throw new HttpException('El correo electrónico ya está en uso', HttpStatus.CONFLICT);
        }

        const phoneExist = await this.usersRepository.findOneBy({phone: phone})
        if (phoneExist){
            throw new HttpException('El número de teléfono ya está en uso', HttpStatus.CONFLICT);
        }

        const newUser = this.usersRepository.create(user);
        let rolesIds: string[] = [];

        if (user.rolesIds !== undefined && user.rolesIds !== null){
            rolesIds = user.rolesIds;
        }
        else {
            rolesIds.push('CLIENT')
        }

        const roles = await this.rolesRepository.findBy({id: In(rolesIds)});
        newUser.roles = roles;

        const userSaved = await this.usersRepository.save(newUser);
        const rolesString = userSaved.roles.map(rol => rol.id);
        
        const payload = {
            id: userSaved.id, 
            name: userSaved.name,
            roles: rolesString
        };
        const token = this.jwtService.sign(payload);

        const {password, ...safeUser} = userSaved;
        return {
            user: safeUser,
            token: 'Bearer ' + token
        }
    }

    async login(loginData: LoginAuthDto){

        const {email, password} = loginData;
        const userFound = await this.usersRepository.findOne({
            where: {email: email},
            relations: ['roles']
        });
        if (!userFound){
            throw new HttpException('El correo electrónico no está registrado', HttpStatus.NOT_FOUND);
        }

        const isPasswordValid = await compare(password, userFound.password);
        if (!isPasswordValid){
            // 403 FORBIDDEN access denied
            throw new HttpException('La contraseña es incorrecta', HttpStatus.FORBIDDEN);
        }

        const rolesIds = userFound.roles.map(rol => rol.id);

        const payload = {
            id: userFound.id, 
            name: userFound.name, 
            roles: rolesIds
        };
        const token = this.jwtService.sign(payload);

        const {password:_ , ...safeUser} = userFound;
        return {
            user: safeUser,
            token: 'Bearer ' + token
        }
    }


}
