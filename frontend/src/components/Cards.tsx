import type { PokeInfo } from "../pages/Pokedex";

interface PokemonCardProps {
    pokemonInfo: PokeInfo; 
}

const Cards = ({pokemonInfo}:PokemonCardProps) => {
    const {name, hp, image_url, elements = [], abilities=[]} = pokemonInfo;
    return (
        <div className='w-lg h-65 flex border-2 bg-white border-none rounded-lg shadow-2xl shadow-cyan-800 gap-2.5 p-2'>
            <div className=" flex-col justify-center text-center">
                <h2 className="text-xl font-bold">{name}</h2>
                <div className="w-40 h-40">
                    <img className="w-full h-full object-cover" src={image_url} alt={name} />
                </div>
                <div className="flex gap-1 justify-center">
                    {elements.map((e) => {
                        return (
                            <span className="text-white p-1 w-18 rounded-md" style={{backgroundColor:e.color}} key={e.id}>{e.name}</span>
                        )
                    })}
                </div>
            </div>
            <div className="flex-1 pr-2.5">
                <span className="font-medium">HP: <p className="w-full bg-green-400 rounded-lg text-white text-center">{hp}</p></span>
                <p className="font-medium pt-1.5">Abilities</p>
                <div className="flex flex-col gap-2.5">
                    {abilities.map(a => {
                        return(
                            <div key={a.id} className="">
                                <div className="flex justify-between">
                                    {a.name}
                                    <span>Power: {a.power}</span>
                                </div>
                                <p>{a.description}</p>
                            </div>
                        )
                    })}
                </div>
            </div>
        </div>
    )
}

export default Cards